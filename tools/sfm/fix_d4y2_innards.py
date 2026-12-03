# D4Y2 (yokosukad4y2.lua): declara los innards que trae yokosukad4y2_collision.edm y faltaban en el Damage.
# Sin ellos DCS da "Corrupt damage model" y no crea el avion. Uso: python fix_d4y2_innards.py <entrada.lua> <salida.lua>
import sys
src, dst = sys.argv[1], sys.argv[2]
s = open(src, encoding="utf-8", newline="").read()
crlf = "\r\n" in s
s = s.replace("\r\n", "\n")
assert "XArmor00" not in s, "ya parcheado"

def rep(old, new):
    global s
    assert s.count(old) == 1, ("no encontrado o repetido:", old[:80])
    s = s.replace(old, new)

def cell(name):                       # texto de la celda completa ["NAME"] = { ... },
    i = s.index(f'    ["{name}"] = {{')
    j = s.index("\n    },\n", i) + len("\n    },\n")
    return s[i:j]

def add_block(name, lines):           # celda SIN innards: anade innards = {...} al final
    c = cell(name)
    assert "innards" not in c, name
    new = c[:-len("    },\n")] + "        innards = {\n" + "".join(f"            {l}\n" for l in lines) + "        },\n    },\n"
    rep(c, new)

def add_lines(name, lines):           # celda CON innards: anade al principio de su lista
    c = cell(name)
    k = c.index("        innards = {\n") + len("        innards = {\n")
    rep(c, c[:k] + "".join(f"            {l}\n" for l in lines) + c[k:])

add_block("NOSE_LEFT_SIDE", [
    '-- 2 x Type 97 7.7 mm sincronizadas (morro izquierdo)',
    '{ id = "XGun-100",     skin = "Steel",    wall = 0.004 },',
    '{ id = "XAmmoBox-100", skin = "Aluminum", wall = 0.002 },'])
add_block("NOSE_RIGHT_SIDE", [
    '{ id = "XGun-101",     skin = "Steel",    wall = 0.004 },',
    '{ id = "XAmmoBox-101", skin = "Aluminum", wall = 0.002 },'])
add_lines("COCKPIT", [
    '-- Sin blindaje historico real: placas finas para casar con el EDM',
    '{ id = "XArmor00",        skin = "Steel", wall = 0.005 },  -- respaldo del piloto',
    '{ id = "XArmor01",        skin = "Glass", wall = 0.006 },  -- parabrisas (no blindado)',
    '{ id = "XCtrlCrew0Stick", skin = "Steel", wall = 0.003, plenum = 0.001 },'])
add_lines("FUSELAGE_LEFT_SIDE", [
    '-- Ametralladora trasera Type 92 7.7 mm del radio-artillero',
    '{ id = "XGun-102",     skin = "Steel",    wall = 0.004 },',
    '{ id = "XAmmoBox-102", skin = "Aluminum", wall = 0.002 },',
    '{ id = "XArmor02",     skin = "Steel",    wall = 0.003 },  -- mamparo cortafuegos',
    '{ id = "XArmor03",     skin = "Steel",    wall = 0.003 },'])
add_block("WING_L_CENTER", [
    '{ count = 2, durability = 1.10, id = "XSparWLHMid", plenum = 0.22, skin = "Aluminum", wall = 0.010 },'])
add_block("WING_R_CENTER", [
    '{ count = 2, durability = 1.10, id = "XSparWRHMid", plenum = 0.22, skin = "Aluminum", wall = 0.010 },'])
add_block("FIN_L_BOTTOM", [
    '{ count = 2, durability = 0.7, id = "XSparKeelOut", plenum = 0.14, skin = "Aluminum", wall = 0.005 },'])
if crlf: s = s.replace("\n", "\r\n")
open(dst, "w", encoding="utf-8", newline="").write(s)
print("OK")
