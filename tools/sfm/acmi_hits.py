# Impactos por geometria desde un .acmi de Tacview: para cada proyectil, distancia minima (segmento a segmento)
# a su blanco (el T-6 mas cercano al disparar). "Impacto" si pasa a menos de R metros del centro del T-6.
import sys, math, collections
path = sys.argv[1]; R = float(sys.argv[2]) if len(sys.argv) > 2 else 4.0
lon0 = lat0 = 0.0; t = 0.0
obj = {}                                   # id -> dict(name, type, country, pos, track[])
def xyz(lon, lat, alt):
    k = 111320.0
    return ((lon + lon0) * k * math.cos(math.radians(lat0 + lat)), (lat + lat0) * 110540.0, alt)
for line in open(path, encoding="utf-8-sig", errors="replace"):
    line = line.rstrip("\n")
    if not line or line.startswith("//"): continue
    if line.startswith("#"): t = float(line[1:]); continue
    if line.startswith("-"): continue
    head, _, rest = line.partition(",")
    if head == "0":
        for kv in rest.split(","):
            if kv.startswith("ReferenceLongitude="): lon0 = float(kv.split("=")[1])
            if kv.startswith("ReferenceLatitude="): lat0 = float(kv.split("=")[1])
        continue
    o = obj.setdefault(head, {"name": "", "type": "", "c": "", "p": [None, None, None], "tr": []})
    for kv in rest.split(","):
        k, _, v = kv.partition("=")
        if k == "T":
            f = v.split("|")
            for i in range(3):
                if i < len(f) and f[i] != "": o["p"][i] = float(f[i])
            if None not in o["p"]: o["tr"].append((t, xyz(*o["p"])))
        elif k == "Name": o["name"] = v
        elif k == "Type": o["type"] = v
        elif k == "Country": o["c"] = v
planes = {i: o for i, o in obj.items() if "Air" in o["type"] and o["tr"]}
tgts = {i: o for i, o in planes.items() if o["name"] == "t6_texan"}
atks = {i: o for i, o in planes.items() if o["name"] != "t6_texan" and o["name"] != "P-51D-30-NA"}
import bisect
TT = {}
def at(tr, tt):                             # posicion interpolada en el tiempo tt
    key = id(tr)
    if key not in TT: TT[key] = [x[0] for x in tr]
    ts = TT[key]; j = bisect.bisect_right(ts, tt)
    if j == 0: return tr[0][1]
    if j >= len(tr): return tr[-1][1]
    (t1, p1), (t2, p2) = tr[j - 1], tr[j]
    a = (tt - t1) / (t2 - t1) if t2 > t1 else 0
    return tuple(p1[k] + a * (p2[k] - p1[k]) for k in range(3))
def d(a, b): return math.dist(a, b)
res = collections.defaultdict(lambda: [0, 0])          # tipo atacante -> [disparos, impactos]
pairs = collections.defaultdict(lambda: [0, 0])
NP = collections.Counter()
for i, o in obj.items():
    if "Projectile" not in o["type"] or len(o["tr"]) < 1: continue
    t0, p0 = o["tr"][0]
    a = min(atks.values(), key=lambda q: d(at(q["tr"], t0), p0))
    if d(at(a["tr"], t0), p0) > 300: continue
    g = min(tgts.values(), key=lambda q: d(at(q["tr"], t0), p0))
    best = 1e9
    tr = o["tr"]
    for (t1, p1), (t2, p2) in zip(tr, tr[1:] or tr):
        q1, q2 = at(g["tr"], t1), at(g["tr"], t2)           # movimiento relativo lineal en el tramo
        r0 = [p1[j] - q1[j] for j in range(3)]; r1 = [p2[j] - q2[j] for j in range(3)]
        dv = [r1[j] - r0[j] for j in range(3)]; dd = sum(x * x for x in dv)
        s_ = 0 if dd == 0 else max(0.0, min(1.0, -sum(r0[j] * dv[j] for j in range(3)) / dd))
        best = min(best, math.sqrt(sum((r0[j] + s_ * dv[j]) ** 2 for j in range(3))))
        if best < R: break
    res[a["name"]][0] += 1; res[a["name"]][1] += best < R
    sh = o["name"].replace("weapons.shells.", ""); pairs[(a["name"], sh)][0] += 1; pairs[(a["name"], sh)][1] += best < R
    NP[len(o["tr"])] += 1
print(f"Impacto = la bala pasa a menos de {R:.0f} m del centro del T-6 (envergadura 12,8 m)")
print(f"{'atacante':20s} | disparos | impactos | % acierto")
for k, (n, h) in sorted(res.items(), key=lambda x: -x[1][1] / max(1, x[1][0])):
    print(f"{k:20s} | {n:8d} | {h:8d} | {100 * h / n:6.1f}%")

print()
print(f"{'atacante':20s} {'bala':30s} | disparos | % acierto")
for (k, sh), (n, h) in sorted(pairs.items()):
    print(f"{k:20s} {sh:30s} | {n:8d} | {100 * h / n:6.1f}%")
print("puntos por trayectoria de bala:", sorted(NP.items())[:8])
