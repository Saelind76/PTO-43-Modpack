# Uso: python analyze_gun.py dcs.log  -> punteria por tipo (blanco T-6 recto a 306 km/h, hasta derribarlo)
import sys, collections
R, D = [], collections.defaultdict(list)
for line in open(sys.argv[1], encoding="utf-8", errors="replace"):
    i = line.find("GUN,")
    if i < 0: continue
    f = line[i + 4:].strip().split(",")
    if f[0] == "START": R, D = [], collections.defaultdict(list)
    elif f[0] == "E": print("ERROR", f[1:])
    elif f[0] == "S": D[int(f[1])].append(float(f[3]))
    elif f[0] == "R": R.append((int(f[1]), f[2], int(f[3]), int(f[4]), int(f[5]), f[7] if len(f) > 7 else "-"))
agg = collections.OrderedDict()
for i, k, h, b, n, kt in R:
    a = agg.setdefault(k, [0, 0, 0, [], []]); a[0] += h; a[1] += b; a[2] += n; a[3] += D[i]; a[4].append(kt)
print(f"{'tipo':20s} | impactos | rafagas | disparos | % acierto | impactos/rafaga | dist. media al abrir fuego | derribo (s)")
for k, (h, b, n, d, kt) in agg.items():
    print(f"{k:20s} | {h:8d} | {b:7d} | {n:8d} | {100 * h / n if n else 0:8.1f}% | {h / b if b else 0:15.2f} | {sum(d) / len(d) if d else 0:6.0f} m | {" ".join(kt)}")
