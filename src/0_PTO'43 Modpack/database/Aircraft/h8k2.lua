-- ============================================================================================================
-- [PTO '43] Kawanishi H8K2 Type 2 Flying Boat Model 12 "Emily" - AI aircraft (STANDALONE build)
-- Engines: 4x Mitsubishi Kasei 22
-- SFM: DCS_WWII_SFM_Master_Suite_v2.61 (SFM v2.6 rules: real power, real drag, no AI factors). Not flight-tested yet.
-- Flying boat: no wheels in the model. DCS AI cannot operate from water; use it with an air start.
-- Positions are in DCS axes (x forward, y up, z right), measured on Kawanishi_H8K_Emily_EDM.blend (saved file).
-- ============================================================================================================
local _ = _ or function(str) return str end
local CAT_GUN_MOUNT      = CAT_GUN_MOUNT or 8
local WSTYPE_PLACEHOLDER = WSTYPE_PLACEHOLDER or 0
-- Gun mount constructor. Shells are declared in PTO43SA_weapons.lua (loaded first by entry.lua).
-- shell: one name, or a list of two (ball + incendiary, belted 1:1).
local function jp_gun(tbl, name, shell, count, rate, burst, aft)
    tbl.category                = CAT_GUN_MOUNT
    tbl.name                    = name
    tbl.supply                  = { shells = (type(shell) == "table") and shell or {shell},
                                    mixes = (type(shell) == "table" and #shell == 2) and {{1, 2}} or {{1}}, count = count }
    tbl.gun                     = { max_burst_length = burst, rates = {rate}, recoil_coeff = 1.0, barrels_count = 1,
                                    trigger = { name = "GunTrigger" } }
    tbl.ejector_pos             = {0.0, -0.1, 0.0}
    tbl.ejector_dir             = {0, -1, 0}
    tbl.supply_position         = tbl.supply_position or {0, 0, 0}
    tbl.aft_gun_mount           = aft
    tbl.effective_fire_distance = tbl.effective_fire_distance or 800
    tbl.drop_cartridge          = 204
    tbl.azimuth_initial         = tbl.azimuth_initial or 0     -- DEGREES
    tbl.elevation_initial       = tbl.elevation_initial or 0
    tbl.effects                 = { { name = "FireEffect", arg = tbl.effect_arg_number or 350 }, { name = "SmokeEffect" } }
    tbl.effect_arg_number       = nil
    if declare_weapon then declare_weapon(tbl) end
    return tbl
end
-- 20 mm Type 99 Model 1 cannons (drum fed). Turrets: the model animates azimuth only (args 450 / 452 / 454);
-- the elevation args below have no animation in the EDM, so the barrels do not tilt visually.
local function Type99_20mm(tbl, name, count) return jp_gun(tbl, name, "PTO43SA_20mm_Type99_1", count, 520, 60, tbl.aft_gun_mount or false) end
h8k2 = {
    Name        = "h8k2",
    DisplayName = _("[PTO43] Kawanishi H8K2 -Emily-"),
    Picture     = current_mod_path .. "/Textures/ImagesGUI/h8k2.png",
    Rate        = 50,
    Shape       = "h8k2",          -- Shapes/h8k2.edm
    propellorShapeType  = "3ARG_PROC_BLUR",   -- procedural blur disc on every PROP_LOCATOR_n
    propellorShapeName  = "h8k2_blade.FBX", -- one blade, +Y radial, radius 1.83 m; static blades hidden by args 475-478
    propellorShapeBlurX = 1.0,
    shape_table_data = {
        {
            file = "h8k2", life = 30, vis = 3, desrt = "A-20G_destr", fire = {300, 2},
            username = "h8k2", index = WSTYPE_PLACEHOLDER,
            classname = "lLandPlane", positioning = "BYNORMAL", drawonmap = true,
        },
        { name = "A-20G_destr", file = "A-20G_destr", fire = {240, 2} },
    },
    mapclasskey = "P0091000027",
    attribute   = {wsType_Air, wsType_Airplane, wsType_Intruder, WSTYPE_PLACEHOLDER, "Bombers"},
    Categories  = {},
    Countries   = {"Japan"},
    -- Flying boat: DCS has no water take-off or landing for AI aircraft. Use it from a runway or, better,
    -- with an air start. The "gear" below is two contact points on the hull keel and one on the aft hull.
    LandRWCategories    = { [1] = { Name = "Runway" } },
    TakeOffRWCategories = { [1] = { Name = "Runway" } },

-- ------------------------------------------------------------------------------------------------------------
-- 1. PRIMARY GENERAL & AI PARAMETERS (Master Suite v2.61 output)
-- ------------------------------------------------------------------------------------------------------------
M_empty                 = 18380, -- [kg] Operational empty weight
M_nominal               = 24500, -- [kg] Standard combat flight weight
M_max                   = 32500, -- [kg] Maximum permissible takeoff weight (MTOW)
M_fuel_max              = 12000, -- [kg] Full internal fuel capacity mass
wing_area               = 160.00, -- [m^2] Reference wing gross planform area
wing_span               = 38.00, -- [m] Tip-to-tip wingspan
wing_type               = 0, -- [enum] 0 = Straight / Trapezoidal wing
length                  = 28.15, -- [m] Overall fuselage length
height                  = 9.25, -- [m] Ground parked height (measured on the EDM)

-- Flight Test & AI Operational Airspeeds (TAS / CAS)
V_max_sea_level         = 250.0, -- [m/s] v2.6: AI speed cap kept high (real Vmax SL = 116.7 m/s)
V_max_h                 = 212.0, -- [m/s] v2.6: AI speed cap kept high (real Vmax at altitude = 129.7 m/s)
V_max_altitude          = 212.0, -- [m/s] Backward compatibility alias for V_max_h
V_opt                   = 75.8, -- [m/s] Optimal cruise speed (0.65 * V_max_sea_level)
V_take_off              = 46.7, -- [m/s] Takeoff rotation airspeed
V_land                  = 50.6, -- [m/s] Landing approach airspeed
Vy_max                  = 8.1, -- [m/s] Initial sea-level rate of climb
H_max                   = 8760, -- [m] Service ceiling
Mach_max                = 0.69, -- Maximum permissible dive Mach limit

-- Static Thrust Ratings for AI & Catapult Calculation (Froude Momentum T0 in kgf)
thrust_sum_max          = 6134, -- [kgf] Maximum military static thrust for AI & catapult calculation
thrust_sum_ab           = 6134, -- [kgf] Identical to thrust_sum_max (no afterburner)

CAS_min                 = 38.1, -- [m/s] Minimum safe calibrated airspeed
Ny_min                  = -1.5, -- Minimum allowable G factor
Ny_max                  = 3.6, -- Maximum structural G limit for AI
wing_root_chord         = 5.20, -- [m] Theoretical centerline/root chord
wing_tip_chord          = 2.20, -- [m] Tip chord
wing_sweep              = 3.5, -- [deg] Quarter-chord sweep angle
tand_gear_max           = 0.577, -- Gear suspension deflection parameter

    average_fuel_consumption = 0.9,
    has_afteburner           = false,
    has_speedbrake           = false,
    main_gear_pos            = { -1.00, -2.40, 1.20 },   -- wheel axle, gear down
    nose_gear_pos            = { -12.00, -1.30, 0.00 },   -- aft hull contact point (no tail wheel)
    main_gear_wheel_diameter = 0.80,
    nose_gear_wheel_diameter = 0.40,
    wing_tip_pos             = { -0.30, 3.32, 19.00 },
    AOA_take_off             = 0.14,
    bank_angle_max           = 45,
    flaps_maneuver           = 0.5,
    range                    = 7150,
    Ny_max_e                 = 3.6,
    stores_number            = 2,
    sound_name               = "engine",
    radar_can_see_ground     = false,
    detection_range_max      = 0,
    IR_emission_coeff        = 0.1,
    IR_emission_coeff_ab     = 0,
    RCS                      = 30,
    tanker_type              = 0,
    is_tanker                = false,
    brakeshute_name          = 0,

    engines_count   = 4,
    engines_nozzles = {
        [1] = { pos = { 1.70,  1.90,  7.21}, elevation = math.rad(-5.0), azimuth = math.rad(  8.0), diameter = 0.12,
                exhaust_length_ab = 0.0, exhaust_length_ab_K = 0.0, smokiness_level = 0.045, engine_number = 1 },
        [2] = { pos = { 1.70,  1.47,  3.23}, elevation = math.rad(-5.0), azimuth = math.rad(  8.0), diameter = 0.12,
                exhaust_length_ab = 0.0, exhaust_length_ab_K = 0.0, smokiness_level = 0.045, engine_number = 2 },
        [3] = { pos = { 1.70,  1.47, -3.22}, elevation = math.rad(-5.0), azimuth = math.rad( -8.0), diameter = 0.12,
                exhaust_length_ab = 0.0, exhaust_length_ab_K = 0.0, smokiness_level = 0.045, engine_number = 3 },
        [4] = { pos = { 1.70,  1.90, -7.21}, elevation = math.rad(-5.0), azimuth = math.rad( -8.0), diameter = 0.12,
                exhaust_length_ab = 0.0, exhaust_length_ab_K = 0.0, smokiness_level = 0.045, engine_number = 4 },
    },
    fires_pos = {
        [1] = { 2.10,  2.30,  7.21 }, -- engine 1 (right outer)
        [2] = { 2.10,  2.05,  3.23 }, -- engine 2 (right inner)
        [3] = { 2.10,  2.05, -3.22 }, -- engine 3 (left inner)
        [4] = { 2.10,  2.30, -7.21 }, -- engine 4 (left outer)
        [5] = {-1.50,  2.20,  4.50 }, -- right wing tanks
        [6] = {-1.50,  2.20, -4.50 }, -- left wing tanks
        [7] = {-2.00,  0.00,  0.00 }, -- hull tanks
        [8] = {-12.00,  1.00,  0.00 }, -- aft hull
    },
    crew_size    = 10,
    crew_members = {
        [1] = { pilot_name = 56, ejection_seat_name = 0, drop_canopy_name = 0,
                pos = { 5.40,  1.10, -0.63}, canopy_pos = { 5.40,  1.80, -0.63},
                drop_parachute_name = "pilot_raf_parachute", role = "pilot", role_display_name = _("Pilot") },
        [2] = { pilot_name = 56, ejection_seat_name = 0, drop_canopy_name = 0,
                pos = { 5.40,  1.10,  0.63}, canopy_pos = { 5.40,  1.80,  0.63},
                drop_parachute_name = "pilot_raf_parachute", role = "copilot", role_display_name = _("Copilot") },
        [3] = { pilot_name = 56, ejection_seat_name = 0, drop_canopy_name = 0,
                pos = { 9.00,  0.30,  0.00}, canopy_pos = { 9.00,  1.00,  0.00},
                drop_parachute_name = "pilot_raf_parachute", role = "gunner", role_display_name = _("Bow Gunner / Bombardier") },
        [4] = { pilot_name = 56, ejection_seat_name = 0, drop_canopy_name = 0,
                pos = { 7.50,  0.60,  0.00}, canopy_pos = { 4.45,  2.30,  0.00},
                drop_parachute_name = "pilot_raf_parachute", role = "navigator", role_display_name = _("Navigator / Commander") },
        [5] = { pilot_name = 56, ejection_seat_name = 0, drop_canopy_name = 0,
                pos = { 3.50,  1.00,  0.00}, canopy_pos = { 3.50,  2.30,  0.00},
                drop_parachute_name = "pilot_raf_parachute", role = "flight engineer", role_display_name = _("Flight Engineer") },
        [6] = { pilot_name = 56, ejection_seat_name = 0, drop_canopy_name = 0,
                pos = { 2.00,  1.00,  0.00}, canopy_pos = { 2.00,  2.30,  0.00},
                drop_parachute_name = "pilot_raf_parachute", role = "operator", role_display_name = _("Radio Operator") },
        [7] = { pilot_name = 56, ejection_seat_name = 0, drop_canopy_name = 0,
                pos = {-7.00,  1.90,  0.00}, canopy_pos = {-7.00,  2.80,  0.00},
                drop_parachute_name = "pilot_raf_parachute", role = "gunner", role_display_name = _("Dorsal Turret Gunner") },
        [8] = { pilot_name = 56, ejection_seat_name = 0, drop_canopy_name = 0,
                pos = {-5.20,  1.20, -1.00}, canopy_pos = {-5.20,  1.20, -1.40},
                drop_parachute_name = "pilot_raf_parachute", role = "gunner", role_display_name = _("Left Blister Gunner") },
        [9] = { pilot_name = 56, ejection_seat_name = 0, drop_canopy_name = 0,
                pos = {-5.20,  1.20,  1.00}, canopy_pos = {-5.20,  1.20,  1.40},
                drop_parachute_name = "pilot_raf_parachute", role = "gunner", role_display_name = _("Right Blister Gunner") },
        [10] = { pilot_name = 56, ejection_seat_name = 0, drop_canopy_name = 0,
                pos = {-16.90,  1.60,  0.00}, canopy_pos = {-17.00,  2.50,  0.00},
                drop_parachute_name = "pilot_raf_parachute", role = "gunner", role_display_name = _("Tail Gunner") },
    },

    SingleChargeTotal = 0, CMDS_Incrementation = 0, ChaffDefault = 0, ChaffChargeSize = 0,
    FlareDefault = 0, FlareChargeSize = 0, CMDS_Edit = false,
    CanopyGeometry = { azimuth = {-160.0, 160.0}, elevation = {-50.0, 90.0} },
    Sensors  = {},
    HumanRadio = { frequency = 127.5, editable = true, minFrequency = 100.000, maxFrequency = 156.000, modulation = MODULATION_AM },

    -- 5x 20 mm Type 99-1: bow, dorsal and tail turrets (animated in azimuth), two waist blisters (not animated).
    -- crewMemberInCommandIdx follows crew_members above. Rest directions in DEGREES (180 = aft).
    -- To check in DCS: turning direction of args 450/452/454 and the sign of the blister azimuths.
    Guns = {
        Type99_20mm({ muzzle_pos = { 11.04, 0.00, 0.00}, supply_position = { 9.60, 0.00, 0.00},
                      turret = { H_Arg = 452, H_Min = -35, H_Max = 35, H_Vel = 40, V_Arg = 453, V_Min = -30, V_Max = 40, V_Vel = 40,
                                 crewMemberInCommandIdx = 3, name = "Bow_Turret" } }, "PTO43SA_H8K2_Type99_Bow", 300),
        Type99_20mm({ muzzle_pos = { -8.13, 2.45, 0.00}, supply_position = {-7.05, 2.10, 0.00}, azimuth_initial = 180.0, aft_gun_mount = true,
                      turret = { H_Arg = 450, H_Min = -90, H_Max = 90, H_Vel = 40, V_Arg = 451, V_Min = 0, V_Max = 70, V_Vel = 40,
                                 crewMemberInCommandIdx = 7, name = "Dorsal_Turret" } }, "PTO43SA_H8K2_Type99_Dorsal", 300),
        Type99_20mm({ muzzle_pos = {-18.20, 1.55, 0.00}, supply_position = {-16.80, 1.55, 0.00}, azimuth_initial = 180.0, aft_gun_mount = true,
                      turret = { H_Arg = 454, H_Min = -40, H_Max = 40, H_Vel = 40, V_Arg = 455, V_Min = -30, V_Max = 40, V_Vel = 40,
                                 crewMemberInCommandIdx = 10, name = "Tail_Turret" } }, "PTO43SA_H8K2_Type99_Tail", 300),
        Type99_20mm({ muzzle_pos = { -5.20, 1.30, -1.45}, supply_position = {-5.20, 1.00, -1.00}, azimuth_initial = -90.0,
                      elevation_initial = 5.0, aft_gun_mount = true }, "PTO43SA_H8K2_Type99_Blister_L", 200),
        Type99_20mm({ muzzle_pos = { -5.20, 1.30,  1.45}, supply_position = {-5.20, 1.00,  1.00}, azimuth_initial = 90.0,
                      elevation_initial = 5.0, aft_gun_mount = true }, "PTO43SA_H8K2_Type99_Blister_R", 200),
    },

    -- Two racks under the inner wing, between hull and inner nacelle (by coordinates: no connectors in the model).
    -- Historical loads: 2x Type 91 torpedo, 2x 800 kg, or up to 8x 250 kg (multi-bomb racks not made yet: 1 per station).
    Pylons = {
        pylon(1, 0, -0.30, 1.20, -2.15, {DisplayName = "Wing rack L"},
        {
            { CLSID = "PTO43SA_JP_TYPE91_TORPEDO", arg_value = 0.25, Type = 1, arg_increment = 0.0 },
            { CLSID = "PTO43SA_JP_TYPE99_800KG",   arg_value = 0.25 },
            { CLSID = "PTO43SA_JP_TYPE98_250KG",   arg_value = 0.25 },
        }),
        pylon(2, 0, -0.30, 1.20,  2.15, {DisplayName = "Wing rack R"},
        {
            { CLSID = "PTO43SA_JP_TYPE91_TORPEDO", arg_value = 0.25, Type = 1, arg_increment = 0.0 },
            { CLSID = "PTO43SA_JP_TYPE99_800KG",   arg_value = 0.25 },
            { CLSID = "PTO43SA_JP_TYPE98_250KG",   arg_value = 0.25 },
        }),
    },

    Tasks = {
        aircraft_task(AntishipStrike),
        aircraft_task(GroundAttack),
        aircraft_task(Reconnaissance),
    },
    DefaultTask = aircraft_task(AntishipStrike),

-- ------------------------------------------------------------------------------------------------------------
-- 2. STANDARD FLIGHT MODEL (SFM) - Master Suite v2.61 (SFM v2.6 rules), no AI tuning factors
-- ------------------------------------------------------------------------------------------------------------
SFM_Data = {
    aerodynamics = {
        -- Control authority & stability derivatives (DCS convention)
        Cy0         = 0.2073, -- Zero-AoA 3D Wing Lift Coefficient (Rigorous Formulation)
        Mzalfa      = 7.5000, -- Pitch moment stability derivative (positive in DCS)
        Mzalfadt    = 1.7625, -- Pitch rate damping factor (positive in DCS)
        kjx         = 0.6926, -- Roll inertia factor
        kjz         = 0.0005, -- Yaw directional stability factor
        Czbe        = -0.0152, -- Directional weathercock side force derivative

        -- Drag & high-lift coefficients
        cx_gear     = 0.0000, -- Landing gear parasite drag increment
        cx_flap     = 0.0500, -- FIX v1.4: antes 0.0353 (flaps grandes del H8K2, resistencia como el resto del pack)
        cy_flap     = 0.5500, -- FIX v1.4: antes 0.4385 (el Emily pesado no sustentaba a 105 kn)
        cx_brk      = 0.0000, -- Airbrake / dive flap parasite drag increment

        table_data = {
            --      M     Cx0      Cya      B       B4     Omxmax  Aldop  Cymax
            [1]  = {0.00, 0.03443, 0.078, 0.05203, 0.37888, 0.009, 9.58, 0.938}, -- Static / Taxi
            [2]  = {0.08, 0.03443, 0.078, 0.05236, 0.26522, 0.064, 11.77, 1.100}, --Clean Stall Speed (Vs) / Deep Dogfight
            [3]  = {0.15, 0.03362, 0.078, 0.05322, 0.22733, 0.136, 13.21, 1.200}, -- Zoom Climb Threshold / Final Approach
            [4]  = {0.24, 0.03268, 0.078, 0.05521, 0.13261, 0.200, 14.10, 1.250}, -- Corner Speed / Optimal Sustained Turn
            [5]  = {0.34, 0.03183, 0.078, 0.05883, 0.09851, 0.227, 14.28, 1.225}, -- High Energy Combat / Peak Roll Rate
            [6]  = {0.44, 0.03130, 0.078, 0.06452, 0.07578, 0.156, 12.99, 1.063}, -- Max Level Speed (Vmax) / Fast Cruise
            [7]  = {0.55, 0.03130, 0.078, 0.07459, 0.15155, 0.077, 9.78, 0.813}, -- Dive Entry (Vne) / Heavy Control Stiffening
            [8]  = {0.65, 0.03172, 0.078, 0.09009, 0.37888, 0.038, 7.05, 0.600}, -- Wave Drag Onset (M_CR) / Roll Lockout
            [9]  = {0.75, 0.04705, 0.065, 0.11892, 1.51552, 0.020, 5.52, 0.400}, -- Transonic Drag Divergence (M_DD)
            [10] = {0.85, 0.13374, 0.044, 0.18748, 6.06208, 0.008, 4.52, 0.225}, -- Terminal Structural Shock / Safety Limit
        }, -- end of table_data
    }, -- end of aerodynamics

    -- --------------------------------------------------------------------------------------------------------
    -- 3. PISTON ENGINE & SUPERCHARGER SPECIFICATION (SFM_Data.engine, typeng = 2)
    -- --------------------------------------------------------------------------------------------------------
    engine = {
        Nominal_RPM           = 2500.0, -- Full Throttle Rated Crankshaft RPM
        Nmg                   = 23.0, -- [%] Idle RPM Percentage
        MinRUD                = 0, -- Minimum throttle state
        MaxRUD                = 1, -- Maximum throttle state
        MaksRUD               = 1.00, -- 100% Military Dry Power Position
        ForsRUD               = 1.00, -- Emergency War Power (WEP) Position
        typeng                = 2, -- [enum] 2 = Piston engine with propeller dynamics
        type                  = "Radial", -- multi-engine: "Radial" as on the Modpack G4M2 / Ki-45
        Startup_Prework       = 12, -- Cranking duration before ignition
        Startup_RPMs          = { {0, 0}, {1, 66}, {4.6, 66}, {5, 300}, {5.5, 450}, {7, 500}, {9, 800}, {12, 900} },
        Startup_Ignition_Time = 7, -- Seconds to cylinder firing catch
        Shutdown_Duration     = 6.8, -- Spindown duration in seconds
        cylinder_firing_order = {1, 10, 5, 14, 9, 4, 13, 8, 3, 12, 7, 2, 11, 6},

        -- Mechanical & Thermodynamic Engine Dimensions
        Displ                 = 42.10, -- [L] Engine displacement in liters
        Stroke                = 0.170, -- [m] Piston stroke in meters
        V_pist_0              = 14.17, -- [m/s] Mean linear piston velocity at nominal METO RPM
        k_Eps                 = 7.00, -- Geometric cylinder compression ratio
        k_gearbox             = 1.46, -- Engine/propeller gearbox reduction ratio

        -- Supercharger & Intake Manifold Pressure Regulation
        hMaxEng               = 5.0, -- [km] Critical full-throttle altitude
        k_boost               = 1.45, -- Supercharger boost stage multiplier
        k_cfug                = 0.0014, -- Centrifugal compressor pressure rise factor
        k_vel                 = 0.017, -- Intake ram air recovery factor
        k_adiab_1             = 0.0230, -- Supercharger Stage 1 charge heating coefficient
        k_adiab_2             = 0.0450, -- Supercharger Stage 2 charge heating coefficient
        k_after_cool          = 0.000, -- Engine intercooling booster efficiency (v2.6 by supercharger type)
        MAX_Manifold_P_1      = 125000, -- [Pa] Max continuous/METO manifold pressure
        MAX_Manifold_P_2      = 144000, -- [Pa] Military dry takeoff manifold pressure
        MAX_Manifold_P_3      = 144000, -- [Pa] WEP wet emergency manifold pressure

        -- Deactivation of Linear Power Derivatives (Dynamic Simulation Enforcement)
        dpdh_m                = 1800, -- [Pa/m] 
        dpdh_f                = 1800, -- [Pa/m] 
        cemax                 = 0.37, -- [kg/s] Fuel consumption parameter
        cefor                 = 0.37, -- [kg/s] WEP fuel consumption parameter

        -- Thrust Table (Mach vs Available Thrust Pmax/Pfor in Newtons)
        -- FIX v1.4: la tabla seguia escalada al N_indic_0 antiguo (la mitad). Reescalada x1.5753
        -- con el mismo criterio T ~ (A*P^2)^(1/3) que Jill/Betty/Ki-49: 15040 N por motor.
        table_data = {
            --      M     Pmax (N)   
            [1]  = {0.00, 15040.0}, -- Static Takeoff Thrust
            [2]  = {0.08, 14301.5}, -- Takeoff Roll
            [3]  = {0.15, 13535.9}, -- Climb Accel
            [4]  = {0.24, 12603.5}, -- Combat Climb
            [5]  = {0.34, 11656.0}, -- Fast Cruise
            [6]  = {0.44, 10723.4}, -- Near Vne
            [7]  = {0.55, 9896.2}, -- High Speed Dive
            [8]  = {0.65, 9339.8}, -- Dive Compressibility
            [9]  = {0.75, 8978.8}, -- Transonic Buffeting
            [10] = {0.85, 7114.0}, -- Propeller Windmilling Limit
        }, -- end of engine table_data

        -- Cooling, Friction & Governor Dynamics
        dcx_eng               = 0.015, -- Engine cooling and momentum intake drag
        Nu_0                  = 1.20, -- Propeller static thrust coefficient at V=0
        Nu_1                  = 0.89, -- Propeller advance ratio (J) decay coefficient
        Nu_2                  = 0.0014, -- Helical tip Mach shock loss coefficient
        N_indic_0             = 1380000, -- 2026-12-06: Kasei 22 de la hoja v2.7, por motor (antes 705931, la mitad)
        N_fr_0                = 0.0971, -- 2026-12-06: v2.6: ED friction x N_indic_0/1023040
        N_fr_1                = 0.027, -- 2026-12-06: v2.6: ED friction x N_indic_0/1023040
        P_oil                 = 495438, -- [Pa] Engine oil operating pressure
        k_oil                 = 0.00004, -- Oil viscosity shearing resistance
        k_piston              = 3000, -- IMEP piston velocity scaler
        k_reg                 = 0.0050, -- Constant-speed governor tracking gain
        prop_direction        = 1, -- Propeller rotation direction from Engine_Database
        Init_Mom              = 220, -- [N*m] Starter cranking torque
        D_prop                = 3.50, -- [m] Propeller disc tip-to-tip diameter
        MOI_prop              = 42.0, -- [kg*m^2] Propeller polar mass moment of inertia
        prop_pitch_min        = 22.0, -- [deg] Fine pitch limit for takeoff
        prop_pitch_max        = 56.0, -- [deg] Coarse pitch limit for dive/cruise
        prop_pitch_feather    = 75.0, -- [deg] Feathered streamlined pitch angle
        prop_blades_count     = 4, -- Propeller blade count

    }, -- end of engine
}, -- end of SFM_Data

-- Damage model: the 46 collision shells of h8k2_collision.edm (no X-Ray, so no innards).
-- Engines are numbered like the model's propeller locators (and like the Modpack G4M2, right side first):
--   1 = right outer (PROP_LOCATOR_0, args 407/475)   2 = right inner (PROP_LOCATOR_1, 408/476)
--   3 = left inner  (PROP_LOCATOR_2, 409/477)        4 = left outer  (PROP_LOCATOR_3, 410/478)
-- Shells were renamed in the collision .blend for this standalone (see the standalone README).
Damage = verbose_to_dmg_properties({
    ["NOSE_BOTTOM"] = {
        critical_damage = 9.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 4.0, skin = "Aluminum", thickness = 0.0016, spar = "Truss"},
    },
    ["NOSE_LEFT_SIDE"] = {
        critical_damage = 8.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 3.6, skin = "Aluminum", thickness = 0.0014, spar = "Truss"},
    },
    ["NOSE_RIGHT_SIDE"] = {
        critical_damage = 8.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 3.6, skin = "Aluminum", thickness = 0.0014, spar = "Truss"},
    },
    ["COCKPIT"] = {
        critical_damage = 8.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 3.2, skin = "Glass", thickness = 0.0040, spar = "Truss"},
    },
    ["CABIN_LEFT_SIDE"] = {
        critical_damage = 5.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 2.4, skin = "Glass", thickness = 0.0040, spar = "Truss"},
    },
    ["CABIN_RIGHT_SIDE"] = {
        critical_damage = 5.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 2.4, skin = "Glass", thickness = 0.0040, spar = "Truss"},
    },
    ["FUSELAGE_LEFT_SIDE"] = {
        critical_damage = 16.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 6.0, skin = "Aluminum", thickness = 0.0016, spar = "Truss"},
        children = {"NOSE_LEFT_SIDE", "COCKPIT", "CABIN_LEFT_SIDE", "TAIL_LEFT_SIDE", "WING_L_IN", "TURRET_UP"},
    },
    ["FUSELAGE_RIGHT_SIDE"] = {
        critical_damage = 16.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 6.0, skin = "Aluminum", thickness = 0.0016, spar = "Truss"},
        children = {"NOSE_RIGHT_SIDE", "CABIN_RIGHT_SIDE", "TAIL_RIGHT_SIDE", "WING_R_IN", "NOSE_BOTTOM", "TURRET_BOW"},
    },
    ["TAIL_LEFT_SIDE"] = {
        critical_damage = 10.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 4.0, skin = "Aluminum", thickness = 0.0012, spar = "Truss"},
        children = {"FIN_L_BOTTOM", "STABILIZER_L_IN", "TURRET_TAIL"},
    },
    ["TAIL_RIGHT_SIDE"] = {
        critical_damage = 10.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 4.0, skin = "Aluminum", thickness = 0.0012, spar = "Truss"},
        children = {"STABILIZER_R_IN"},
    },
    ["WING_L_IN"] = {
        critical_damage = 18.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 7.0, skin = "Aluminum", thickness = 0.0016, spar = "FlangeBeam"},
        children = {"WING_L_CENTER", "FLAP_L", "MTG_3"},
        fuel_tank = {critical_damage = 3.0, volume = 3000.0, integrity_loss_rate = 0.45},
        failures = {
            { "FUEL_TANK_00_MINOR_LEAK", 0.40 },
            { "FUEL_TANK_00_MEDIUM_LEAK", 0.25 },
            { "FUEL_TANK_00_MAJOR_LEAK", 0.15 },
            { "FUEL_TANK_00_FIRE", 0.20 },
            { "FUEL_TANK_00_EXPLODED", 0.03 },
        },
    },
    ["WING_R_IN"] = {
        critical_damage = 18.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 7.0, skin = "Aluminum", thickness = 0.0016, spar = "FlangeBeam"},
        children = {"WING_R_CENTER", "FLAP_R", "MTG_2"},
        fuel_tank = {critical_damage = 3.0, volume = 3000.0, integrity_loss_rate = 0.45},
        failures = {
            { "FUEL_TANK_01_MINOR_LEAK", 0.40 },
            { "FUEL_TANK_01_MEDIUM_LEAK", 0.25 },
            { "FUEL_TANK_01_MAJOR_LEAK", 0.15 },
            { "FUEL_TANK_01_FIRE", 0.20 },
            { "FUEL_TANK_01_EXPLODED", 0.03 },
        },
    },
    ["WING_L_CENTER"] = {
        critical_damage = 14.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 5.5, skin = "Aluminum", thickness = 0.0014, spar = "FlangeBeam"},
        children = {"WING_L_OUT", "MTG_4", "FLOAT_L"},
        fuel_tank = {critical_damage = 3.0, volume = 2200.0, integrity_loss_rate = 0.45},
        failures = {
            { "FUEL_TANK_02_MINOR_LEAK", 0.40 },
            { "FUEL_TANK_02_MEDIUM_LEAK", 0.25 },
            { "FUEL_TANK_02_MAJOR_LEAK", 0.15 },
            { "FUEL_TANK_02_FIRE", 0.20 },
            { "FUEL_TANK_02_EXPLODED", 0.03 },
        },
    },
    ["WING_R_CENTER"] = {
        critical_damage = 14.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 5.5, skin = "Aluminum", thickness = 0.0014, spar = "FlangeBeam"},
        children = {"WING_R_OUT", "MTG_1", "FLOAT_R"},
        fuel_tank = {critical_damage = 3.0, volume = 2200.0, integrity_loss_rate = 0.45},
        failures = {
            { "FUEL_TANK_03_MINOR_LEAK", 0.40 },
            { "FUEL_TANK_03_MEDIUM_LEAK", 0.25 },
            { "FUEL_TANK_03_MAJOR_LEAK", 0.15 },
            { "FUEL_TANK_03_FIRE", 0.20 },
            { "FUEL_TANK_03_EXPLODED", 0.03 },
        },
    },
    ["WING_L_OUT"] = {
        critical_damage = 9.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 3.5, skin = "Aluminum", thickness = 0.0012, spar = "FlangeBeam"},
        children = {"AILERON_L"},
    },
    ["WING_R_OUT"] = {
        critical_damage = 9.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 3.5, skin = "Aluminum", thickness = 0.0012, spar = "FlangeBeam"},
        children = {"AILERON_R"},
    },
    ["AILERON_L"] = {
        critical_damage = 2.5,
        args = {-1},
        damage_boundary = 0.50,
        droppable = false,
        construction = {durability = 1.2, skin = "Fabric", thickness = 0.0005, spar = "Truss"},
    },
    ["AILERON_R"] = {
        critical_damage = 2.5,
        args = {-1},
        damage_boundary = 0.50,
        droppable = false,
        construction = {durability = 1.2, skin = "Fabric", thickness = 0.0005, spar = "Truss"},
    },
    ["FLAP_L"] = {
        critical_damage = 3.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 1.5, skin = "Aluminum", thickness = 0.0010, spar = "Truss"},
    },
    ["FLAP_R"] = {
        critical_damage = 3.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 1.5, skin = "Aluminum", thickness = 0.0010, spar = "Truss"},
    },
    ["FLOAT_L"] = {
        critical_damage = 3.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 1.5, skin = "Aluminum", thickness = 0.0010, spar = "Truss"},
    },
    ["FLOAT_R"] = {
        critical_damage = 3.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 1.5, skin = "Aluminum", thickness = 0.0010, spar = "Truss"},
    },
    ["FIN_L_BOTTOM"] = {
        critical_damage = 7.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 3.0, skin = "Aluminum", thickness = 0.0012, spar = "FlangeBeam"},
        children = {"FIN_L_TOP", "RUDDER"},
    },
    ["FIN_L_TOP"] = {
        critical_damage = 4.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 2.0, skin = "Aluminum", thickness = 0.0010, spar = "FlangeBeam"},
    },
    ["RUDDER"] = {
        critical_damage = 3.0,
        args = {-1},
        damage_boundary = 0.50,
        droppable = false,
        construction = {durability = 1.2, skin = "Fabric", thickness = 0.0005, spar = "Truss"},
    },
    ["STABILIZER_L_IN"] = {
        critical_damage = 6.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 2.6, skin = "Aluminum", thickness = 0.0012, spar = "FlangeBeam"},
        children = {"STABILIZER_L_OUT", "ELEVATOR_L"},
    },
    ["STABILIZER_R_IN"] = {
        critical_damage = 6.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 2.6, skin = "Aluminum", thickness = 0.0012, spar = "FlangeBeam"},
        children = {"STABILIZER_R_OUT", "ELEVATOR_R"},
    },
    ["STABILIZER_L_OUT"] = {
        critical_damage = 4.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 1.8, skin = "Aluminum", thickness = 0.0010, spar = "FlangeBeam"},
    },
    ["STABILIZER_R_OUT"] = {
        critical_damage = 4.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 1.8, skin = "Aluminum", thickness = 0.0010, spar = "FlangeBeam"},
    },
    ["ELEVATOR_L"] = {
        critical_damage = 2.5,
        args = {-1},
        damage_boundary = 0.50,
        droppable = false,
        construction = {durability = 1.1, skin = "Fabric", thickness = 0.0005, spar = "Truss"},
    },
    ["ELEVATOR_R"] = {
        critical_damage = 2.5,
        args = {-1},
        damage_boundary = 0.50,
        droppable = false,
        construction = {durability = 1.1, skin = "Fabric", thickness = 0.0005, spar = "Truss"},
    },
    ["TURRET_BOW"] = {
        critical_damage = 2.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 1.0, skin = "Glass", thickness = 0.0040, spar = "Truss"},
    },
    ["TURRET_UP"] = {
        critical_damage = 2.5,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 1.2, skin = "Glass", thickness = 0.0040, spar = "Truss"},
    },
    ["TURRET_TAIL"] = {
        critical_damage = 2.5,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 1.2, skin = "Glass", thickness = 0.0040, spar = "Truss"},
    },
    ["MTG_1"] = {
        critical_damage = 6.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 3.0, skin = "Aluminum", thickness = 0.0012, spar = "Truss"},
        children = {"ENGINE_1"},
    },
    ["ENGINE_1"] = {
        critical_damage = 7.0,
        args = {-1},
        damage_boundary = 0.10,
        droppable = false,
        construction = {durability = 3.8, skin = "CastIron", thickness = 0.014, spar = "Rod"},
        children = {"ROTOR_1"},
        failures = {
            { "ENG0_OIL_RADIATOR_0_PIERCED", 0.40 },
            { "ENG0_OIL_HOSE_0_LEAK",        0.35 },
            { "ENG0_JAMMED",                 0.15 },
        },
    },
    ["ROTOR_1"] = {
        critical_damage = 2.5,
        args = {-1},
        droppable = false,
        construction = {durability = 1.6, skin = "Steel", thickness = 0.0035, spar = "Rod"},
    },
    ["MTG_2"] = {
        critical_damage = 6.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 3.0, skin = "Aluminum", thickness = 0.0012, spar = "Truss"},
        children = {"ENGINE_2"},
    },
    ["ENGINE_2"] = {
        critical_damage = 7.0,
        args = {-1},
        damage_boundary = 0.10,
        droppable = false,
        construction = {durability = 3.8, skin = "CastIron", thickness = 0.014, spar = "Rod"},
        children = {"ROTOR_2"},
        failures = {
            { "ENG1_OIL_RADIATOR_0_PIERCED", 0.40 },
            { "ENG1_OIL_HOSE_0_LEAK",        0.35 },
            { "ENG1_JAMMED",                 0.15 },
        },
    },
    ["ROTOR_2"] = {
        critical_damage = 2.5,
        args = {-1},
        droppable = false,
        construction = {durability = 1.6, skin = "Steel", thickness = 0.0035, spar = "Rod"},
    },
    ["MTG_3"] = {
        critical_damage = 6.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 3.0, skin = "Aluminum", thickness = 0.0012, spar = "Truss"},
        children = {"ENGINE_3"},
    },
    ["ENGINE_3"] = {
        critical_damage = 7.0,
        args = {-1},
        damage_boundary = 0.10,
        droppable = false,
        construction = {durability = 3.8, skin = "CastIron", thickness = 0.014, spar = "Rod"},
        children = {"ROTOR_3"},
        failures = {
            { "ENG2_OIL_RADIATOR_0_PIERCED", 0.40 },
            { "ENG2_OIL_HOSE_0_LEAK",        0.35 },
            { "ENG2_JAMMED",                 0.15 },
        },
    },
    ["ROTOR_3"] = {
        critical_damage = 2.5,
        args = {-1},
        droppable = false,
        construction = {durability = 1.6, skin = "Steel", thickness = 0.0035, spar = "Rod"},
    },
    ["MTG_4"] = {
        critical_damage = 6.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 3.0, skin = "Aluminum", thickness = 0.0012, spar = "Truss"},
        children = {"ENGINE_4"},
    },
    ["ENGINE_4"] = {
        critical_damage = 7.0,
        args = {-1},
        damage_boundary = 0.10,
        droppable = false,
        construction = {durability = 3.8, skin = "CastIron", thickness = 0.014, spar = "Rod"},
        children = {"ROTOR_4"},
        failures = {
            { "ENG3_OIL_RADIATOR_0_PIERCED", 0.40 },
            { "ENG3_OIL_HOSE_0_LEAK",        0.35 },
            { "ENG3_JAMMED",                 0.15 },
        },
    },
    ["ROTOR_4"] = {
        critical_damage = 2.5,
        args = {-1},
        droppable = false,
        construction = {durability = 1.6, skin = "Steel", thickness = 0.0035, spar = "Rod"},
    },
}),

DamageParts = {},

lights_data = { typename = "collection", lights = {
    [1] = { typename = "collection", lights = {} },
    [2] = { typename = "collection", lights = {} },     -- no landing light connector in the model
    [3] = { typename = "collection", lights = {
        { typename = "omnilight", connector = "BANO_1", color = {0.99, 0.11, 0.3}, pos_correction = {0, 0, -0.2}, argument = 190 }, -- left, red
        { typename = "omnilight", connector = "BANO_2", color = {0, 0.894, 0.6}, pos_correction = {0, 0,  0.2}, argument = 191 }, -- right, green
        { typename = "omnilight", connector = "BANO_0", color = {1, 1, 1},       pos_correction = {0, 0,  0},   argument = 192 }, -- tail, white
    }},
    [4] = { typename = "collection", lights = {} },
    [5] = { typename = "collection", lights = {} },
}},
}

add_aircraft(h8k2)
