# Changelog — [PTO'43] Modpack

All notable changes to the modpack. Newest version first.
From 1.1 on, releases are full packages. Older hotfixes are cumulative on top of **1.0 BETA**.

## [Unreleased] — BETA 1.3 (in progress)

### AI flight model: SFM v2.6 *(tested in DCS)*
- The per-aircraft AI power and drag cuts of 1.2 are gone. Every aircraft now uses its **real engine power**, scaled like the Merlin of ED's P-51D: `N_indic_0 = real power [W] × 21.536 / displacement [L]`.
- Supercharger settings follow ED's patterns: single-stage, two-stage / high altitude, or low-altitude single-stage.
- Friction losses scale with engine power (with ED's values, low-power engines lost up to 10 %).
- AI speed caps raised to ED's values (`V_max_sea_level` 250, `V_max_h` 212 m/s), so they no longer clip the AI.
- Drag trims measured in flight: Ki-44 ×1.16, Ki-61 ×1.20, Ki-45 ×1.22, B6N2 ×1.17, F4F and F6F ×0.84.
- SBD and B6N2: induced drag was 3.7 times too high; fixed. SBD now uses its real engine (R-1820-60, 1200 hp).
- Result in the DCS test (AI Ace, combat weight): **13 of 14 aircraft within 5 % of their historical speed**, at low level and at critical altitude. Details: [docs/sfm](docs/sfm/README.md).

### New aircraft (former standalone mods) *(needs testing inside the modpack)*
- **Lockheed P-38G Lightning** (`P-38G`): 5 liveries.
- **Nakajima B5N2 Kate** (`b5n2`): 2 liveries, Type 91 torpedo and Japanese bombs.
- **Aichi D3A2 Val** (`d3a2`): 2 liveries.
- ~~Nakajima Ki-49-II Donryu~~ (`ki49_donryu`): **removed from the release**, the model is not finished. It will come back in a later version.
- **Mitsubishi Ki-21-II Sally** (`ki21_sally`, standalone V4.0.0): 1 livery.
- **Kawanishi H8K2 Emily** (`h8k2`): 2 liveries.
- Kate, Val and Emily ordnance now loads from `database/Weapons/PTO43SA_weapons.lua` (guarded, `PTO43SA_` names).
- **Ki-49 and Ki-21:** removed two bomb options the modpack never declared (`PTO43_IJN_TYPE98_250KG`, `PTO43_IJN_TYPE2_500KG`); the `PTO_JP_*` 250 / 500 kg bombs remain.
- **Do not activate these standalone mods together with the modpack** (the same aircraft would be declared twice).

### Aircraft
- **F6F Hellcat:** replaced by the Hellcat V3.0 model (`f6f_hellcat`) with three liveries. The old `F6F5` entry is no longer loaded.
- **D4Y2 Suisei (Judy):** back in the modpack, with three liveries. Fixed "Corrupt damage model" (damage parts missing in the lua).
- **F4F and F6F:** pilots now bail out (the canopy and bailout sequence were missing).
- **SBD:** four new liveries.

### Weapons
- **12.7 mm (.50 cal and Ho-103):** the bullets had twice the drag of ED's .50 and fell short. They now use ED's drag. Hit rates in the test: F6F 24 %, Ki-43 26 %, F4F 13 % (ED P-51D: 11 %).

### Bug fixes
- **B6N1 Jill, D4Y2 Judy:** could not take off from a carrier. The invalid `"Runway"` entry in `LandRWCategories` / `TakeOffRWCategories` is gone.
- **Engine power:** B6N1 Jill, G4M2 Betty, Ki-21 Sally and D4Y2 Judy were producing about half their real power (the v2.6 `N_indic_0` formula). They now use the real power in watts (`hp x 735.5`): Jill and Betty 1,302,000 W, Sally 1,120,000 W, Judy 1,013,000 W, with friction scaled to match.
- **H8K2 Emily:** thrust table rescaled to the real engine power (15,040 N per engine, `thrust_sum_max` 6134 kgf) and larger flap lift (`cy_flap` 0.55). At full fuel it weighs 30.6 t and needs about 1.4 km of runway; use 50-60 % fuel on short runways.
- **Betty, Sally:** damage parts with `args = {-1}`, so flaps no longer turn transparent.
- **SBD Dauntless:** carrier take-off and landing categories added; the nose gap between cowling and fuselage and the hole in the belly are closed in the new model.
- **D4Y2 Judy:** blurred propeller (`d4y2_blade.FBX` and a `PROP_LOCATOR_0` in the model).
- **Zuikaku / Shokaku:** aircraft no longer cross the island when taking off. One take-off lane, ten rows.
- **B6N1 Jill:** texture warning in the log fixed in the three Weathered liveries.
- **F4F Wildcat:** liveries reduced to "1943 VC-39" and a new Grey on the current model's UV.
- **Ki-49 Donryu:** removed from the release (see above).

### Known issues
- **P-39:** 10 % slow at altitude.
- **AI climb** is 13–60 % faster than the historical figures (ED's own P-51D AI is about 30 % faster too).
- **F6F:** in equal-start dogfights it does not open fire on the Ki-43. Under investigation.
- **.50 cal:** slow to shoot down a T-6 (F4F: 34 hits without a kill in 3 passes).
- Ki-45 bailout not checked yet.

## [1.2-beta] — 2026-11-28

Full package. It replaces all earlier versions.

### New aircraft: North American AT-6D Texan *(needs testing)*
- Two crew figures, 12 liveries (default: USAAF / SNJ-5 natural metal), three .30 cal guns and five pylons, with collision and X-ray models.
- **Its AI performance is not calibrated yet.**

### AI flight performance (11 aircraft calibrated in flight)
- Engine power and drag used by the AI were re-tuned on the A6M3, Ki-43, Ki-44, Ki-61, Ki-45, B6N2, G4M2, F4F, F6F, P-39 and SBD, based on AI test flights in DCS. These are AI tuning factors, not historical data.
- The AI now uses takeoff flaps (full setting for the A6M3, Ki-61, B6N2, G4M2, F4F, F6F and SBD; first stage for the Ki-43, Ki-44, Ki-45 and P-39).
- **Takeoff first:** the B6N2, G4M2 and SBD keep more power so they can take off, and the Ki-61 has more flap lift. In the last armed AI takeoff test all 13 takeoffs succeeded.

### Carriers
- **Independence:** longer takeoff run (117 m to 146 m).
- **Zuikaku:** takeoff point moved aft for a longer run (about 118 m to 168 m). **The deck now has 10 spawn spots instead of 16**; check missions that place more aircraft on it.

### Aircraft fixes
- **F4F-4 and F6F:** removed modern leftover attributes (F/A-18C type, air refuelling).
- **F4F-4 and Ki-44:** gun convergence angles fixed (DCS reads them in degrees).
- **G4M2 Betty:** X-ray model disabled, because with it the AI engines stopped after a couple of minutes.
- **Ki-61 and P-39:** water radiator damage now produces a leak.

### Models and textures
- **F4F-4:** new retexture and updated model *(needs testing)*.
- **Ki-43:** fixed the hollow-looking pilot face.
- **A6M3:** new pilot figure *(needs testing)*.
- **Ki-44:** updated model *(needs testing)*.

### Known issues
- **AT-6D:** not tested in game yet. AI speed and climb may not match its data card. Please report if its AI engine stops after a few minutes.
- **B6N2, G4M2 and SBD** climb much faster than their target values (the price of reliable takeoffs).
- **F6F:** in the carrier test it dipped close to the water shortly after takeoff.
- Landings and combat balance have not been validated with the new AI values.
- The Ki-61 has not been re-measured in flight since its flap change.
- G4M2 internal damage without the X-ray model has not been checked.
- **G4M2:** liveries do not work.
- **USS Cleveland and USS Montpelier:** railings are misplaced (offset from the hull).
- Carried over from earlier versions, not rechecked: G4M2 propellers look poor; A6M3 guns have no convergence set and may show no muzzle flash; A6M3 and Ki-45 wing bomb positions may need adjustment; USS Independence AA fire is unconfirmed.

## [1.1-beta] — 2026-11-27

Full package.

### Added
- Nakajima Ki-44 (Tojo): model, collision and X-ray models, drop tank and four liveries.

### Changed *(needs testing)*
- G4M2 Betty: updated model, textures and database entry; new X-721 livery.
- Removed `Shapes/aircraft/g4_m2_blade.FBX` (a `g4m_blade.FBX` file was added).
- Includes everything from 1.0.1.

## [1.0.1-beta] — 2026-11-26

Hotfix on top of **1.0 BETA**. Install 1.0 BETA first, then extract the hotfix over it and overwrite.

> Items marked *(needs testing)* have not been confirmed in game yet. Reports are welcome in Issues.

### Fixed — weapons
- Japanese bombs (30 / 60 / 250 / 500 kg) and the Type 91 torpedo were never registered, so no Japanese aircraft could load them.
- 30 kg and 60 kg Japanese bombs had no texture.
- Ki-61: guns now fire [PTO'43] Ho-103 and Ho-5 ammunition (was German and modern 35 mm rounds).
- F6F Hellcat: rockets, bombs and tank were attached to connectors missing from the model; stations repositioned *(needs testing)*.
- F4F Wildcat: removed the oversized belly tank (it was the Hellcat 150 gal tank).
- G4M2 Betty: tiny bombs fixed; single bomb-bay station with 4 × 250 kg and 12 × 60 kg options *(needs testing)*.

### Changed — historical armament *(needs testing)*
- **A6M3:** now armed — 2 × 7.7 mm Type 97, 2 × 20 mm Type 99, 330 L centerline tank, 30/60 kg wing bombs.
- **Ki-45 KAIc:** new 250/60 kg underwing bombs; 20 mm now uses Japanese ammunition.
- **Ki-61:** four guns (the extra pair was removed).
- **Ki-43, B6N2, G4M2:** Japanese stores only.
- **F6F:** 6 × .50 cal (was 20 mm); US stores only, German bombs and rockets removed.
- **F4F-4:** 100 lb wing bombs only.
- **SBD:** 1,000 / 500 lb centerline and 100 lb wing bombs; HVAR and GB-4 removed.
- **P-39N:** belly station only (500 / 250 lb bomb or 75 gal tank); empty stations removed.

### Fixed — ships
- USS Independence, Cleveland and Montpelier: texture names clashed between ships, which affected AA mounts and other details *(needs testing)*.
- USS Independence: added the missing ship wake file.

### Fixed — aircraft visuals
- G4M2 Betty: the procedural FBX propeller is disabled; the model's own propellers are used.

### Missions
- Updated CAF-SANDBOX quick-start mission.
- Added the `PTO'43` and `PTO'43-2` quick-start missions.

### Known issues
- G4M2 Betty propellers still look poor: the model has no propeller locators and needs a new 3D export.
- A6M3 guns have no convergence set and may show no muzzle flash.
- A6M3 and Ki-45 wing bomb positions may need adjustment.
- USS Independence AA fire and the Cleveland railings are still unconfirmed.

### Credits for this version
- Type C cargo ship, T2 Cimarron oiler, Dale tanker, Type 91 torpedo definition and Japanese bomb texture adapted from the Community PTO Pack by Mike "Pikey".

## [1.0-beta] — 2026-11-26

First public beta. [Release page](https://github.com/Saelind76/PTO-43-Modpack/releases/tag/v1.0-beta)

### Added
- **Aircraft (10):** A6M3 Model 32, Ki-43-II, Ki-61, Ki-45 KAIc, B6N, G4M2, F4F, F6F, SBD, P-39N.
- **Ships (12):** Zuikaku, Zuiho, Haruna, Kumano, Akizuki, Type C cargo; Independence, Baltimore, Cleveland class (incl. Montpelier), Cassin Young, T2 Cimarron, Dale tanker.
- Shared weapons, shells, fuze belts and sensors core.
- CAF-Sandbox quick-start mission.
