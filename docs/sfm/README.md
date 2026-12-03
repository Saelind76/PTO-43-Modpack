# AI flight model — SFM v2.6

The modpack aircraft are flown by the DCS AI only, which uses the Simple Flight Model (SFM). Version 2.6
(BETA 1.3) drops the per-aircraft "AI tuning factors" of 1.2. Every aircraft uses its real engine power and
real drag. A few drag trims were measured in flight. Each aircraft keeps its historical character.

- Sheet: [`DCS_WWII_SFM_Master_Suite_v2.6.xlsx`](DCS_WWII_SFM_Master_Suite_v2.6.xlsx). Pick an aircraft in
  `SFM_Calculator`; `Lua_Output` gives the lua block. The changes are listed in `Changelog_v2_4` (rows 45–55).
- Scripts used for the tests: [`tools/sfm/`](../../tools/sfm/).

## How the DCS AI uses the SFM engine (measured)

Tests with ED's P-51D as the control, changing one parameter at a time:

| Change | Speed 300 m | Speed 5000 m | Climb, low | Climb 6–9 km |
|---|---|---|---|---|
| Displacement ×0.7 | −15 % | −20 % | −29 / −42 % | −56 % |
| k_gearbox 2.09 → 1.46 | −8 % | −6 % | 0 / −14 % | −11 % |
| k_adiab_1 0.038 → 0.019 | 0 | −17 % | −23 / −36 % | 0 |
| k_adiab_2 0.056 → 0.038 | 0 | 0 | 0 | −46 % |
| k_after_cool 0.54 → 0 | 0 | −12 % | −12 / −29 % | ceiling 8100 m |
| Nominal RPM ×0.85, manifold pressures ×0.8, hMaxEng 4.5 / 8.5, k_Eps | 0 to +3 % | | | |

- Sea-level power is proportional to `N_indic_0 × Displ`. RPM, manifold pressures, `hMaxEng`, `k_boost` and
  `k_Eps` have no effect on the AI.
- Power loss with altitude: `k_adiab_1` sets it at medium altitude (up to ~5 km), `k_adiab_2` above 6 km,
  `k_after_cool` at both.
- Friction (`N_fr_0`, `N_fr_1`) is computed from displacement and RPM, not from power. With ED's values a
  low-power engine loses a much larger share.
- The AI never flies faster than `V_max_sea_level` at low level, even with spare power.

## Rules

1. `N_indic_0 = real power [W] × 21.536 / Displ [L]` (ED P-51D: 1720 hp, 27 L, 1 023 040).
2. Supercharger, by engine type (ED patterns):

   | Type | k_adiab_1 | k_adiab_2 | k_after_cool | ED examples |
   |---|---|---|---|---|
   | Single stage | 0.023 | 0.045 | 0 | FW-190A8, I-16, La-7 |
   | Two stage / high altitude | 0.037923 | 0.0562 | 0.54 | P-51D, F4U |
   | Single stage, low altitude | 0.019 | 0.042 | 0 | (AT-6) |

3. Cx0 from the sheet with no AI cut, times the measured trim: Ki-44 1.16, Ki-61 1.20, Ki-45 1.22, B6N2 1.17,
   F4F 0.84, F6F 0.84.
4. Induced drag `B = 1.2 / (π · AR · 0.8)`.
5. `V_max_sea_level = 250`, `V_max_h = 212` m/s. `hMaxEng` and `k_boost` real (no effect on the AI).
6. `Nu_0 = 1.2`.
7. `N_fr_0 = 0.072 × N_indic_0 / 1 023 040`, `N_fr_1 = 0.02 × N_indic_0 / 1 023 040`.
8. 12.7 mm bullets: ED's .50 drag, `cx = {0.5, 0.61, 0.8, 0.17, 2.0}`, `k1 = 1.4e-08`.

## Result (DCS, AI Ace, combat weight, 2026-12-02)

Difference from the historical figure:

| Aircraft | Speed 300 m | Speed at critical alt. | Climb 500–1500 m |
|---|---|---|---|
| P-51D (ED control) | −4 % | −2 % | −3 % |
| A6M3 | +4 % | +3 % | +33 % |
| Ki-43 | −4 % | −2 % | +13 % |
| Ki-44 | 0 % | +5 % | +22 % |
| Ki-61 | +3 % | +2 % | +40 % |
| Ki-45 | +1 % | +2 % | +61 % |
| B6N2 (no torpedo) | +2 % | +4 % | +57 % |
| G4M2 | +3 % | 0 % | +25 % |
| D4Y2 | 0 % | 0 % | +20 % |
| SBD (no bombs) | +5 % | +1 % | +56 % |
| P-39 | +2 % | −10 % | +3 % |
| AT-6 | +2 % | +1 % | +50 % |
| F4F | +1 % | −4 % | +22 % |
| F6F | −2 % | −4 % | −5 % |

Speed is within 5 % for 13 of 14 aircraft. Climb is high, as it is for ED's own P-51D AI (about 30 % faster to
altitude than the historical data).

## 12.7 mm gunnery

Target: a T-6 flying straight (not immortal, because DCS sends no hit events for immortal units). Hits came
from the DCS log and from Tacview geometry (`tools/sfm/acmi_hits.py`).

All modpack 12.7 mm bullets had twice the drag of ED's .50 and fell short. In the same passes a Ki-61 hit
with 98 % of its 20 mm rounds and 8 % of its 12.7 mm. After the fix: F6F 24 %, Ki-43 26 %, F4F 13 %
(ED P-51D 11 %).
