# SFM IA v2.6 (2026-12-02) aplicado a los luas REALES del Modpack. Reglas deducidas de las rondas cal12-cal17:
#  1. N_indic_0 = P_real[W] x 21,536 / Displ  (Merlin del P-51D de ED: 1720 CV, 27 L, N 1 023 040). Nu_0 1,2.
#  2. Compresor segun el motor: una etapa / dos etapas o alta cota / una etapa de cota baja (patrones de ED).
#  3. Cx0 = la de la hoja SIN el recorte de IA, x ajuste de resistencia medido en vuelo (ronda 17).
#  4. B (resistencia inducida) = 1,2/(pi*AR*0,8) donde la hoja la triplicaba (SBD, B6N2).
#  5. V_max_sea_level 250, V_max_h 212: que no hagan de tope a la IA.
#  6. Perdidas por friccion N_fr_0 / N_fr_1 = 0,072 / 0,02, como ED.
# Uso: python apply_v26.py <carpeta con los luas> <salida>
import re, sys, os, json, math
import make_nu
IN, OUT = sys.argv[1], sys.argv[2]
DATA = {d["lua"][:-4]: d for d in json.load(open("aidata.json", encoding="utf-8"))}
K = 1023040 * 27 / 1282600
ONE, TWO, LOW = ("0.023", "0.045", "0"), ("0.037923", "0.0562", "0.54"), ("0.019", "0.042", "0")
# archivo: (potencia real W, Displ forzada, compresor, ajuste Cx0, arreglar B, clave Cx0 original)
PLAN = {
 "A6M3_M32": (850000, None, ONE, 1.00, False, "A6M3_M32"),
 "ki43_II": (850000, None, ONE, 1.00, False, "ki43_II"),
 "ki_44_hei": (1100000, None, ONE, 1.16, False, "ki_44_hei"),
 "Kawasaki_Ki_61_pto": (865000, None, ONE, 1.20, False, "Kawasaki_Ki_61_pto"),
 "Ki45_KAIc": (812000, None, ONE, 1.22, False, "Ki45_KAIc"),
 "b6n1jill": (1320000, None, ONE, 1.17, True, "b6n1jill"),
 "g4_m2": (1320000, None, ONE, 1.00, False, "g4_m2"),
 "yokosukad4y2": (1027000, None, ONE, 1.00, False, "D4Y2"),
 "douglas_dauntless": (895000, 29.9, ONE, 1.00, True, "douglas_dauntless"),
 "P39": (960000, None, TWO, 1.00, False, "P39"),            # prueba: compresor tipo P-51 (en altura iba -10 %)
 "AT6_Texan": (450000, None, LOW, 1.00, False, None),
 "f4f_1942": (890000, None, TWO, 0.84, False, "f4f_1942"),
 "f6f_hellcat": (1580000, None, TWO, 0.84, False, "F6F5"),
}
s0 = open(IN + "/yokosukad4y2.lua", encoding="utf-8").read()
t0 = s0.index("table_data", s0.index("aerodynamics", s0.index("SFM_Data")))
DATA["D4Y2"] = {"cx0": [float(c) / 0.62 for _, c in re.findall(r"\{\s*([\d.]+)\s*,\s*([\d.]+)", s0[t0:t0 + 3000])[:10]]}
num = r"-?\d+(?:\.\d+)?"
ROW = re.compile(r"\{\s*(" + num + r")\s*,\s*(" + num + r")\s*,\s*(" + num + r")\s*,\s*(" + num + r")\s*,(.*?)\}")
TAG = " -- SFM v2.6 2026-12-02"

def sub(s, k, val, need=True):
    s2, n = re.subn(r"(?m)^([ \t]*" + k + r"[ \t]*=[ \t]*)(-?[\d.eE+]+)([ \t]*,?)", lambda m: m.group(1) + val + m.group(3), s, count=1)
    assert n == 1 or not need, k
    return s2

def get(s, k): return float(re.search(r"(?m)^\s*" + k + r"\s*=\s*(-?[\d.eE+]+)", s).group(1))

def span(s):
    a = s.index("aerodynamics", s.index("SFM_Data")); t = s.index("table_data", a); i = s.index("{", t); d = 0
    for j in range(i, len(s)):
        if s[j] == "{": d += 1
        elif s[j] == "}":
            d -= 1
            if d == 0: return i, j + 1

def scale(s, col, k):
    i, j = span(s); n = [0]
    def f(m):
        g = list(m.groups()); g[col] = f"{float(g[col]) * k:.5f}"; n[0] += 1
        return "{" + ", ".join(g[:4]) + "," + g[4] + "}"
    part = ROW.sub(f, s[i:j]); assert n[0] >= 10
    return s[:i] + part + s[j:]

def B_at(s):
    i, j = span(s)
    return next(float(m.group(4)) for m in ROW.finditer(s[i:j]) if 0.2 <= float(m.group(1)) <= 0.31)

os.makedirs(OUT, exist_ok=True)
for f, (P, displ, comp, cx, fixb, key) in PLAN.items():
    raw = open(f"{IN}/{f}.lua", encoding="utf-8", newline="").read()
    crlf = "\r\n" in raw
    s = raw.replace("\r\n", "\n")
    if displ: s = sub(s, "Displ", str(displ))
    D = get(s, "Displ"); N = round(P * K / D)
    s, n = re.subn(r"(?m)^([ \t]*N_indic_0[ \t]*=[ \t]*)\d+[^\n]*",
                   lambda m: m.group(1) + f"{N}," + TAG + f": P {P / 745.7:.0f} CV x 21,536 / {D:g} L (antes recorte de IA)", s, count=1); assert n == 1
    s = sub(s, "Nu_0", "1.2")
    s = sub(s, "k_adiab_1", comp[0]); s = sub(s, "k_adiab_2", comp[1]); s = sub(s, "k_after_cool", comp[2])
    s = sub(s, "N_fr_0", "0.072"); s = sub(s, "N_fr_1", "0.02")
    s = sub(s, "V_max_sea_level", "250"); s = sub(s, "V_max_h", "212"); s = sub(s, "V_max_altitude", "212", need=False)
    if key: s = make_nu.restore_cx0(s, DATA[key]["cx0"], f)
    if cx != 1.0: s = scale(s, 1, cx)
    if fixb:
        S, b = get(s, "wing_area"), get(s, "wing_span"); ideal = 1.2 / (math.pi * b * b / S * 0.8)
        s = scale(s, 3, ideal / B_at(s))
    if crlf: s = s.replace("\n", "\r\n")
    open(f"{OUT}/{f}.lua", "w", encoding="utf-8", newline="").write(s)
    print(f"{f:20s} N {N:7d}  comp {comp[0]}/{comp[1]}/{comp[2]}  Cx0 x{cx}{'  B arreglada' if fixb else ''}")
