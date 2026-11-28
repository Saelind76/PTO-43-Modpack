# Changelog — [PTO'43] Modpack

All notable changes to the modpack. Newest version first.
From 1.1 on, releases are full packages. Older hotfixes are cumulative on top of **1.0 BETA**.

## [Unreleased]

_Nothing yet._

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
- Carried over from earlier versions, not rechecked: G4M2 propellers look poor; A6M3 guns have no convergence set and may show no muzzle flash; A6M3 and Ki-45 wing bomb positions may need adjustment; USS Independence AA fire and Cleveland railings are unconfirmed.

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
