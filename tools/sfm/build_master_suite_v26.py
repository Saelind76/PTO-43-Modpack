# Master Suite v2.6: aplica las reglas SFM IA validadas en DCS (2026-12-02/03) sobre la v2.51, editando el XML
# para conservar graficos, validaciones y formulas matriciales.
import re, shutil, os, zipfile
from xml.sax.saxutils import escape
from openpyxl.utils import column_index_from_string as CI
SRC = '/tmp/s26/x'; OUT = '/tmp/s26/v26'
if os.path.exists(OUT): shutil.rmtree(OUT)
shutil.copytree(SRC, OUT)
WS = OUT + '/xl/worksheets/'
def rd(p): return open(p, encoding='utf8').read()
def wr(p, s): open(p, 'w', encoding='utf8').write(s)
def cxml(ref, val, s=None, t=None):
    sa = f' s="{s}"' if s is not None else ''
    if val is None: return f'<c r="{ref}"{sa}/>'
    if isinstance(val, str) and val.startswith('='):
        ta = ' t="str"' if t == 'str' else ''
        return f'<c r="{ref}"{sa}{ta}><f>{escape(val[1:])}</f></c>'
    if isinstance(val, (int, float)): return f'<c r="{ref}"{sa}><v>{val}</v></c>'
    return f'<c r="{ref}"{sa} t="inlineStr"><is><t xml:space="preserve">{escape(str(val))}</t></is></c>'
ROWRE = lambda r: re.compile(rf'<row r="{r}"(?P<attrs>[^>]*?)(?:/>|>(?P<body>.*?)</row>)', re.S)
CELLRE = re.compile(r'<c r="([A-Z]+)(\d+)"[^>]*?(?:/>|>.*?</c>)', re.S)
def style(xml, ref):
    m = re.search(rf'<c r="{ref}"(?: s="(\d+)")?', xml); return m.group(1) if m else None
def put(xml, rownum, cells):
    m = ROWRE(rownum).search(xml)
    if not m:
        nxt = None
        for rm in re.finditer(r'<row r="(\d+)"', xml):
            if int(rm.group(1)) > rownum: nxt = rm.start(); break
        if nxt is None: nxt = xml.index('</sheetData>')
        return xml[:nxt] + f'<row r="{rownum}">' + ''.join(cells[c] for c in sorted(cells, key=CI)) + '</row>' + xml[nxt:]
    attrs = re.sub(r'\s+spans="[^"]*"', '', m.group('attrs')); body = m.group('body') or ''
    cur = {cm.group(1): cm.group(0) for cm in CELLRE.finditer(body)}; cur.update(cells)
    return xml[:m.start()] + f'<row r="{rownum}"{attrs}>' + ''.join(cur[c] for c in sorted(cur, key=CI)) + '</row>' + xml[m.end():]
K = '21.536'                     # = 1023040 x 27 / 1282600 (Merlin P-51D ED): N_indic_0 = P_real[W] x K / Displ

# ---------------- Engine_Database (sheet4): tipo de compresor y R-1820-60 para el SBD
s4 = rd(WS + 'sheet4.xml')
s4 = put(s4, 4, {'AL': cxml('AL4', 'Supercharger type v2.6 (1S / 2S / 1S_LOW)', style(s4, 'AK4'))})
TYPES = {6: '1S', 11: '1S', 12: '1S', 13: '1S', 25: '1S', 28: '2S', 29: '2S', 39: '1S', 40: '1S_LOW', 41: '1S', 42: '1S'}
row31 = re.search(r'<row r="31".*?</row>', s4, re.S).group(0)
vals31 = {cm.group(1): cm.group(0) for cm in CELLRE.finditer(row31)}
r42 = {}
for c, x in vals31.items():
    x = x.replace(f'r="{c}31"', f'r="{c}42"')
    if c == 'A': x = cxml('A42', 'Wright R-1820-60 Cyclone 9', style(s4, 'A31'))
    if c == 'B': x = cxml('B42', '9-Cyl Single-Row Air-Cooled Radial', style(s4, 'B31'))
    if c == 'D': x = cxml('D42', 29.9, style(s4, 'D31'))
    if c == 'E': x = cxml('E42', 0.174, style(s4, 'E31'))
    if c == 'G': x = cxml('G42', 2500, style(s4, 'G31'))
    if c == 'K': x = cxml('K42', 895000, style(s4, 'K31'))
    if c == 'T': x = cxml('T42', '=S42', style(s4, 'T31'))
    if c == 'AH': x = cxml('AH42', '1-3-5-7-9-2-4-6-8', style(s4, 'AH31'))
    r42[c] = x
s4 = put(s4, 42, r42)
for r, t in TYPES.items(): s4 = put(s4, r, {'AL': cxml(f'AL{r}', t, style(s4, f'AK{r}'))})
s4 = s4.replace('<dimension ref="A1:AK1000"/>', '<dimension ref="A1:AL1000"/>')
wr(WS + 'sheet4.xml', s4)

# ---------------- Aircraft_Database (sheet3): ajuste de Cx0 medido en vuelo; SBD con su motor real
s3 = rd(WS + 'sheet3.xml')
s3 = put(s3, 4, {'BB': cxml('BB4', 'Cx0 trim v2.6 (flight-tested, 1 = none)', style(s3, 'BA4'))})
TRIM = {25: 1.16, 19: 1.20, 69: 1.22, 64: 1.17, 9: 0.84, 6: 0.84}
for r, v in TRIM.items(): s3 = put(s3, r, {'BB': cxml(f'BB{r}', v, style(s3, f'BA{r}'))})
s3 = put(s3, 30, {'H': cxml('H30', 'Wright R-1820-60 Cyclone 9', style(s3, 'H30'))})
wr(WS + 'sheet3.xml', s3)

# ---------------- SFM_Calculator (sheet1)
s1 = rd(WS + 'sheet1.xml')
LK = lambda col: f'INDEX(Engine_Database!${col}$5:${col}$55, MATCH($C$6, Engine_Database!$A$5:$A$55, 0))'
T = f'IFERROR({LK("AL")},"")'
s1 = put(s1, 42, {
    'A': cxml('A42', 'Cx0_trim', style(s1, 'A41')),
    'B': cxml('B42', 'Cx0 trim v2.6 (flight-tested drag correction)', style(s1, 'B41')),
    'C': cxml('C42', '=IFERROR(IF(INDEX(Aircraft_Database!$BB$5:$BB$80, MATCH($C$5, Aircraft_Database!$C$5:$C$80, 0))="",1,INDEX(Aircraft_Database!$BB$5:$BB$80, MATCH($C$5, Aircraft_Database!$C$5:$C$80, 0))),1)', style(s1, 'C41')),
    'D': cxml('D42', None, style(s1, 'D41')),
    'E': cxml('E42', '=IF(D42<>"", D42, C42)', style(s1, 'E41')),
    'F': cxml('F42', 'x', style(s1, 'F41')),
    'G': cxml('G42', 'v2.6: multiplies the whole Cx0 column. Measured in DCS AI flight tests (Aircraft_Database col BB)', style(s1, 'G41'))})
CX = {123: '$E$65 * 1.1', 124: '$E$65 * 1.1', 125: '$E$65 * 1.074', 126: '$E$65 * 1.044', 127: '$E$65 * 1.017', 128: '$E$65 * 1'}
for r in range(123, 133):
    f = CX.get(r, f'$E$65 + 20*MAX(0, A{r}-$E$71)^4')
    s1 = put(s1, r, {'B': cxml(f'B{r}', f'=({f})*$E$42', style(s1, f'B{r}'))})
s1 = put(s1, 96, {'E': cxml('E96', f'=IF(D96<>"", D96, ROUND(C96*{K}/E88, 0))', style(s1, 'E96')),
                  'B': cxml('B96', 'Indicated power v2.6: P_real x 21.536 / Displ', style(s1, 'B96')),
                  'G': cxml('G96', 'v2.6: C96 = real takeoff/WEP power [W]. E96 = 1023040 x (P/Displ)/(P51 Merlin 1282600 W / 27 L). In the DCS AI, power ~ N_indic_0 x Displ', style(s1, 'G96'))})
OLD1 = f'IFERROR({LK("N")}, 0.037923)'; OLD2 = f'IFERROR({LK("O")}, 0.0562)'
s1 = put(s1, 99, {'C': cxml('C99', f'=IF({T}="2S",0.037923,IF({T}="1S",0.023,IF({T}="1S_LOW",0.019,{OLD1})))', style(s1, 'C99'))})
s1 = put(s1, 100, {'C': cxml('C100', f'=IF({T}="2S",0.0562,IF({T}="1S",0.045,IF({T}="1S_LOW",0.042,{OLD2})))', style(s1, 'C100'))})
wr(WS + 'sheet1.xml', s1)

# ---------------- Lua_Output (sheet2)
s2 = rd(WS + 'sheet2.xml')
s2 = put(s2, 27, {'A': cxml('A27', '="V_max_sea_level         = 250.0, -- [m/s] v2.6: AI speed cap kept high (real Vmax SL = " & TEXT(SFM_Calculator!$C$159, "0.0") & " m/s)"', '7', 'str')})
s2 = put(s2, 28, {'A': cxml('A28', '="V_max_h                 = 212.0, -- [m/s] v2.6: AI speed cap kept high (real Vmax at altitude = " & TEXT(SFM_Calculator!$C$160, "0.0") & " m/s)"', '7', 'str')})
s2 = put(s2, 29, {'A': cxml('A29', '="V_max_altitude          = 212.0, -- [m/s] Backward compatibility alias for V_max_h"', '7', 'str')})
AKL = 'IFERROR(INDEX(Engine_Database!$AK$5:$AK$55, MATCH(SFM_Calculator!$C$6, Engine_Database!$A$5:$A$55, 0)), 0)'
TL = 'IFERROR(INDEX(Engine_Database!$AL$5:$AL$55, MATCH(SFM_Calculator!$C$6, Engine_Database!$A$5:$A$55, 0)),"")'
s2 = put(s2, 116, {'A': cxml('A116', f'="        k_after_cool          = " & TEXT(IF({TL}="2S",0.54,IF(OR({TL}="1S",{TL}="1S_LOW"),0,{AKL})), "0.000") & ", -- Engine intercooling booster efficiency (v2.6 by supercharger type)"', '7', 'str')})
s2 = put(s2, 148, {'A': cxml('A148', '="        N_fr_0                = " & TEXT(0.072*SFM_Calculator!$E$96/1023040, "0.0000") & ", -- v2.6: ED friction x N_indic_0/1023040"', '7', 'str')})
s2 = put(s2, 149, {'A': cxml('A149', '="        N_fr_1                = " & TEXT(0.02*SFM_Calculator!$E$96/1023040, "0.0000") & ", -- v2.6: ED friction x N_indic_0/1023040"', '7', 'str')})
wr(WS + 'sheet2.xml', s2)

# ---------------- AI_Calibration (sheet9): v2.51 obsoleta + validacion v2.6
s9 = rd(WS + 'sheet9.xml')
HDR = style(s9, 'A81')
rows = [
 ('A84', 'v2.6 (2026-12-03): los factores de la tabla 1 (potencia y Cx0 de IA) quedan OBSOLETOS. La v2.6 no recorta nada: N_indic_0 sale de la potencia real (SFM_Calculator E96), la Cx0 es la del calculo x ajuste medido (Aircraft_Database BB), V_max 250/212, friccion escalada.', HDR),
 ('A86', 'Validacion v2.6 en DCS (IA Ace, peso de combate, luas reales del Modpack). Diferencia frente a la cifra historica:', HDR),
]
for ref, txt, st in rows: s9 = put(s9, int(ref[1:]), {'A': cxml(ref, txt, st)})
VAL = [('Avion', 'V 300 m', 'V altura critica', 'Ascenso 500-1500 m'),
       ('P-51D (control ED)', '-4%', '-2%', '-3%'), ('A6M3', '+4%', '+3%', '+33%'), ('Ki-43', '-4%', '-2%', '+13%'),
       ('Ki-44', '0%', '+5%', '+22%'), ('Ki-61', '+3%', '+2%', '+40%'), ('Ki-45', '+1%', '+2%', '+61%'),
       ('B6N2 (sin torpedo)', '+2%', '+4%', '+57%'), ('G4M2', '+3%', '0%', '+25%'), ('D4Y2', '0%', '0%', '+20%'),
       ('SBD (sin bombas)', '+5%', '+1%', '+56%'), ('P-39', '+2%', '-10%', '+3%'), ('AT-6', '+2%', '+1%', '+50%'),
       ('F4F', '+1%', '-4%', '+22%'), ('F6F', '-2%', '-4%', '-5%'),
       ('Ascenso: la IA de DCS sube mas rapido que los datos historicos tambien en el P-51 de ED (~30 % en tiempo hasta la altura).', '', '', '')]
for i, row in enumerate(VAL):
    r = 87 + i
    s9 = put(s9, r, {c: cxml(f'{c}{r}', v) for c, v in zip('ABCD', row) if v != ''})
s9 = re.sub(r'<dimension ref="A1:M\d+"/>', '<dimension ref="A1:M103"/>', s9)
wr(WS + 'sheet9.xml', s9)

# ---------------- Changelog (sheet8)
s8 = rd(WS + 'sheet8.xml')
hs, bs = style(s8, 'A40'), style(s8, 'A41')
s8 = put(s8, 45, {'A': cxml('A45', 'FIXED IN v2.6', hs), 'B': cxml('B45', 'Where', hs), 'C': cxml('C45', 'Detail', hs)})
CH = [
 ('N_indic_0 from real power', 'SFM_Calculator E96', 'N_indic_0 = P_real x 21.536 / Displ (ED P-51D Merlin: 1720 hp, 27 L, 1 023 040). Replaces the per-aircraft AI power cuts. In the DCS AI, sea-level power ~ N_indic_0 x Displ; RPM, manifold pressures, hMaxEng, k_boost and k_Eps have no effect (sweep test cal14).'),
 ('Supercharger type', 'Engine_Database col AL; SFM_Calculator C99/C100; Lua_Output A116', '1S: k_adiab 0.023/0.045, k_after_cool 0. 2S: 0.037923/0.0562/0.54. 1S_LOW: 0.019/0.042/0. ED patterns (FW-190A8, I-16, La-7 / P-51, F4U). Blank = old values.'),
 ('Friction scaled with power', 'Lua_Output A148/A149', 'N_fr_0 = 0.072 x N/1023040, N_fr_1 = 0.02 x N/1023040. ED friction is computed on displacement and RPM, so low-N engines lost up to 10 %.'),
 ('AI speed caps high', 'Lua_Output A27-A29', 'V_max_sea_level 250, V_max_h 212 m/s, as ED. With the real value the AI never exceeds it.'),
 ('Cx0 trim measured in flight', 'Aircraft_Database col BB; SFM_Calculator row 42', 'Ki-44 1.16, Ki-61 1.20, Ki-45 1.22, B6N2 1.17, F4F 0.84, F6F 0.84. Others 1. Replaces the AI Cx0 cuts.'),
 ('SBD engine', 'Aircraft_Database H30; Engine_Database row 42', 'SBD-5 had the R-2600 (42.6 L, 1810 hp). Now Wright R-1820-60 Cyclone 9 (29.9 L, 1200 hp).'),
 ('Validation', 'AI_Calibration rows 84-102', 'DCS AI tests at combat weight: 13 of 14 within 5 % in speed (P-39 -10 % at altitude). Old AI_Calibration factors obsolete.'),
 ('Induced drag B (SBD / B6N2)', 'SFM_Calculator E68 (unchanged)', 'The sheet formula was right. The x3.7 B was a hand edit in the SBD and B6N2 luas, now corrected there (B = 1.2/(pi x AR x 0.8), 2.7 % below the sheet).'),
 ('Check against the Modpack luas', 'all 13 PTO aircraft', 'Engine block (N_indic_0, k_adiab, k_after_cool, hMaxEng, N_fr, V_max, Nu_0) identical, N_indic_0 +-1. Aero table identical except: B6N2/SBD B -2.7 % in lua; Ki-45/G4M2 lua Cx0 flat above M 0.7 (no wave drag); G4M2 lua Cymax x1.15.'),
 ('Lua fixes outside the sheet (Modpack BETA 1.3)', '-', '.50 cal / Ho-103 12.7 mm shells: ED drag (cx 0.61, k1 1.4e-08), they fell short. F4F/F6F: Door0 with Bailout in mechanimations (pilots did not bail out). D4Y2: missing innards declared.'),
]
for i, (a, b, c) in enumerate(CH):
    r = 46 + i
    s8 = put(s8, r, {'A': cxml(f'A{r}', a, bs), 'B': cxml(f'B{r}', b, bs), 'C': cxml(f'C{r}', c, bs)})
s8 = re.sub(r'<dimension ref="A1:C\d+"/>', '<dimension ref="A1:C55"/>', s8)
wr(WS + 'sheet8.xml', s8)

# ---------------- etiquetas de version
ss = rd(OUT + '/xl/sharedStrings.xml')
for old, new in (('|  v2.51<', '|  v2.6<'), ('(Master Suite v2.51)', '(Master Suite v2.6)'), ('>v2.51 - AI CALIBRATION', '>v2.6 - AI CALIBRATION (v2.51 factors obsolete)')):
    n = ss.count(old); print(old, n); ss = ss.replace(old, new)
wr(OUT + '/xl/sharedStrings.xml', ss)

# ---------------- recalc al abrir
if os.path.exists(OUT + '/xl/calcChain.xml'):
    os.remove(OUT + '/xl/calcChain.xml')
    ct = rd(OUT + '/[Content_Types].xml'); ct = re.sub(r'<Override PartName="/xl/calcChain.xml"[^>]*/>', '', ct); wr(OUT + '/[Content_Types].xml', ct)
    rl = rd(OUT + '/xl/_rels/workbook.xml.rels'); rl = re.sub(r'<Relationship [^>]*calcChain[^>]*/>', '', rl); wr(OUT + '/xl/_rels/workbook.xml.rels', rl)
wbx = rd(OUT + '/xl/workbook.xml')
if 'fullCalcOnLoad' not in wbx: wbx = re.sub(r'<calcPr([^/]*)/>', r'<calcPr\1 fullCalcOnLoad="1"/>', wbx)
wr(OUT + '/xl/workbook.xml', wbx)
dst = '/tmp/s26/DCS_WWII_SFM_Master_Suite_v2.6.xlsx'
if os.path.exists(dst): os.remove(dst)
with zipfile.ZipFile(dst, 'w', zipfile.ZIP_DEFLATED) as z:
    z.write(OUT + '/[Content_Types].xml', '[Content_Types].xml')
    for root, _, fs in os.walk(OUT):
        for f in fs:
            p = os.path.join(root, f); arc = os.path.relpath(p, OUT)
            if arc != '[Content_Types].xml': z.write(p, arc)
print('ok', dst)
