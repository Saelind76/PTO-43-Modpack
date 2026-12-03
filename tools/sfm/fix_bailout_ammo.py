# Arreglo BETA 1.3 para F4F / F6F (modpack y standalone):
#  1. mechanimations: anade Door0 con Bailout -> TearCanopy (sin el, DCS no tiene secuencia de abandono y el piloto no salta)
#  2. crew_members: crew_size = 1, cupula "F6F5_Canopy" (EDM existente), piloto y paracaidas pilot_p51
#  3. balas .50: arrastre de la .50 de ED (cx {0.5, 0.61, 0.8, 0.17, 2.0}, k1 1.4e-08)
# Uso: python fix_bailout_ammo.py <entrada.lua> <salida.lua>
import re, sys
src, dst = sys.argv[1], sys.argv[2]
raw = open(src, encoding="utf-8", newline="").read(); crlf = "\r\n" in raw; s = raw.replace("\r\n", "\n")
DOOR = '''        -- BETA 1.3: cupula y abandono como en ED (P-51D / F4U-1D). Sin Door0, al haber tabla
        -- mechanimations (por las alas plegables) DCS no tiene secuencia de "Bailout" y el piloto no salta.
        Door0 = {
            {Transition = {"Close", "Open"}, Sequence = {{C = {{"Arg", 38, "to", 0.9, "in", 3.0}}}}, Flags = {"Reversible"}},
            {Transition = {"Open", "Close"}, Sequence = {{C = {{"Arg", 38, "to", 0.0, "in", 3.0}}}}, Flags = {"Reversible", "StepsBackwards"}},
            {Transition = {"Any", "Bailout"}, Sequence = {{C = {{"TearCanopy", 0}}}}},
            {Transition = {"Any", "Ditch"}, Sequence = {{C = {{"Arg", 38, "to", 0.9, "in", 1.0}}}}, Flags = {"Reversible"}},
        },
'''
if "Door0" not in s:
    old = "    mechanimations = {\n        FoldableWings = {"
    assert s.count(old) == 1; s = s.replace(old, "    mechanimations = {\n" + DOOR + "        FoldableWings = {")
i = s.index("crew_members = {"); j = s.index("\n    },\n", i) + len("\n    },\n")
pos = re.search(r"pos\s*=\s*(\{[^}]*\})", s[i:j]).group(1)
new = f'''crew_members = {{
        [1] = {{
            pilot_name          = "pilot_p51",
            ejection_seat_name  = 0,
            drop_canopy_name    = "F6F5_Canopy",
            drop_parachute_name = "pilot_p51_parachute",
            pos                 = {pos},
            canopy_pos          = {{0, 0, 0}},
            canopy_arg          = 38,
        }},
    }},
'''
s = s[:i] + new + s[j:]
s = re.sub(r"(?m)^    crew\s*=\s*1,\n", "", s)
if not re.search(r"(?m)^\s*crew_size\s*=", s): s = s.replace("    crew_members = {", "    crew_size    = 1,\n    crew_members = {", 1)
s, n = re.subn(r"(cx\s*=\s*)\{0\.5, 1\.27, 0\.70, 0\.200, 2\.30\}(,)([^\n]*\n\s*k1\s*=\s*)2\.2e-08(,)",
               lambda m: m.group(1) + "{0.5, 0.61, 0.8, 0.17, 2.0}" + m.group(2) + "  -- BETA 1.3: arrastre de la .50 de ED (antes 1.27: las balas se quedaban cortas)" + m.group(3) + "1.4e-08" + m.group(4), s)
if crlf: s = s.replace("\n", "\r\n")
open(dst, "w", encoding="utf-8", newline="").write(s); print(dst, "balas", n)
