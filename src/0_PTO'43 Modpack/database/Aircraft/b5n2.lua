-- ============================================================================================================
-- [PTO '43] Nakajima B5N2 Type 97 Carrier Attack Bomber Model 12 "Kate" - AI aircraft (STANDALONE build)
-- Engine: Nakajima Sakae 11
-- SFM: DCS_WWII_SFM_Master_Suite_v2.61 (SFM v2.6 rules: real power, real drag, no AI factors). Not flight-tested yet.
-- 3D model: Emmanuel Baranger (FlightGear Nakajima-B5N, GPL v2), converted to EDM for [PTO'43].
-- Positions are in DCS axes (x forward, y up, z right), measured on Nakajima_B5N_Kate_EDM_v2_standalone.blend.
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
local function Type92_rear(tbl) return jp_gun(tbl, "PTO43SA_B5N2_Type92_Rear", {"PTO43SA_77mm_Type92", "PTO43SA_77mm_Type92_INC"}, 679, 600, 97, true) end
b5n2 = {
    Name        = "b5n2",
    DisplayName = _("[PTO43] Nakajima B5N2 -Kate-"),
    Picture     = current_mod_path .. "/Textures/ImagesGUI/b5n2.png",
    Rate        = 40,
    Shape       = "b5n2",          -- Shapes/b5n2.edm
    XRayShape   = "b5n2_XRay",
    propellorShapeType  = "3ARG_PROC_BLUR",   -- procedural blur disc on every PROP_LOCATOR_n
    propellorShapeName  = "b5n2_blade.FBX", -- one blade, +Y radial, radius 1.61 m; static blades hidden by arg 475
    propellorShapeBlurX = 1.0,
    shape_table_data = {
        {
            file = "b5n2", life = 16, vis = 3, desrt = "p51-oblomoki", fire = {300, 2},
            username = "b5n2", index = WSTYPE_PLACEHOLDER,
            classname = "lLandPlane", positioning = "BYNORMAL", drawonmap = true,
        },
        { name = "p51-oblomoki", file = "p51-oblomoki", fire = {240, 2} },
    },
    mapclasskey = "P0091000027",
    attribute   = {wsType_Air, wsType_Airplane, wsType_Intruder, WSTYPE_PLACEHOLDER, "Bombers"},
    Categories  = {},
    Countries   = {"Japan"},
    LandRWCategories = {
        [1] = { Name = "AircraftCarrier" },
        [2] = { Name = "AircraftCarrier With Arresting Gear" },
        [3] = { Name = "Runway" },
    },
    TakeOffRWCategories = {
        [1] = { Name = "AircraftCarrier" },
        [2] = { Name = "AircraftCarrier With Catapult" },
        [3] = { Name = "Runway" },
    },

-- ------------------------------------------------------------------------------------------------------------
-- 1. PRIMARY GENERAL & AI PARAMETERS (Master Suite v2.61 output)
-- ------------------------------------------------------------------------------------------------------------
M_empty                 = 2279, -- [kg] Operational empty weight
M_nominal               = 3800, -- [kg] Standard combat flight weight
M_max                   = 4100, -- [kg] Maximum permissible takeoff weight (MTOW)
M_fuel_max              = 680, -- [kg] Full internal fuel capacity mass
wing_area               = 37.70, -- [m^2] Reference wing gross planform area
wing_span               = 15.52, -- [m] Tip-to-tip wingspan
wing_type               = 0, -- [enum] 0 = Straight / Trapezoidal wing
length                  = 10.30, -- [m] Overall fuselage length
height                  = 3.80, -- [m] Ground parked height (measured on the EDM)

-- Flight Test & AI Operational Airspeeds (TAS / CAS)
V_max_sea_level         = 250.0, -- [m/s] v2.6: AI speed cap kept high (real Vmax SL = 91.7 m/s)
V_max_h                 = 212.0, -- [m/s] v2.6: AI speed cap kept high (real Vmax at altitude = 105.0 m/s)
V_max_altitude          = 212.0, -- [m/s] Backward compatibility alias for V_max_h
V_opt                   = 59.6, -- [m/s] Optimal cruise speed (0.65 * V_max_sea_level)
V_take_off              = 40.7, -- [m/s] Takeoff rotation airspeed
V_land                  = 44.1, -- [m/s] Landing approach airspeed
Vy_max                  = 6.6, -- [m/s] Initial sea-level rate of climb
H_max                   = 8260, -- [m] Service ceiling
Mach_max                = 0.69, -- Maximum permissible dive Mach limit

-- Static Thrust Ratings for AI & Catapult Calculation (Froude Momentum T0 in kgf)
thrust_sum_max          = 775, -- [kgf] Maximum military static thrust for AI & catapult calculation
thrust_sum_ab           = 775, -- [kgf] Identical to thrust_sum_max (no afterburner)

CAS_min                 = 30.4, -- [m/s] Minimum safe calibrated airspeed
Ny_min                  = -2.5, -- Minimum allowable G factor
Ny_max                  = 5.2, -- Maximum structural G limit for AI
wing_root_chord         = 2.90, -- [m] Theoretical centerline/root chord
wing_tip_chord          = 1.80, -- [m] Tip chord
wing_sweep              = 1.5, -- [deg] Quarter-chord sweep angle
tand_gear_max           = 0.577, -- Gear suspension deflection parameter

    average_fuel_consumption = 0.25,
    has_afteburner           = false,
    has_speedbrake           = false,
    main_gear_pos                            = { 2.466, -2.188, 1.941 }, -- contacto neumatico pata extendida (arg 3/5=1, arg 4/6=0)
    main_gear_amortizer_direct_stroke        = 0.0,
    main_gear_amortizer_reversal_stroke      = -0.180, -- recorrido compresion arg 4/6 en b5n2.edm (-2.188 -> -2.008)
    main_gear_amortizer_normal_weight_stroke = -0.090, -- compresion estatica en tierra (~50%, contacto en -2.098)
    nose_gear_pos                            = { -4.695, -0.386, 0.000 }, -- contacto rueda de cola (sin amortiguador animado)
    nose_gear_amortizer_direct_stroke        = 0.0,
    nose_gear_amortizer_reversal_stroke      = 0.0,
    nose_gear_amortizer_normal_weight_stroke = 0.0,
    main_gear_wheel_diameter                 = 0.73,
    nose_gear_wheel_diameter                 = 0.18,
    wing_tip_pos             = { 1.00, 0.06, 7.72 },
    AOA_take_off             = 0.14,
    bank_angle_max           = 60,
    flaps_maneuver           = 1.0,
    range                    = 1990,
    Ny_max_e                 = 5.5,
    stores_number            = 1,
    sound_name               = "engine",
    radar_can_see_ground     = false,
    detection_range_max      = 0,
    IR_emission_coeff        = 0.1,
    IR_emission_coeff_ab     = 0,
    RCS                      = 2.5,
    tanker_type              = 0,
    is_tanker                = false,
    brakeshute_name          = 0,

    engines_count   = 1,
    engines_nozzles = {
        [1] = { pos = { 3.70, -0.70, -0.40}, elevation = math.rad(-5.0), azimuth = math.rad(-12.0), diameter = 0.12,
                exhaust_length_ab = 0.0, exhaust_length_ab_K = 0.0, smokiness_level = 0.045, engine_number = 1 },
        [2] = { pos = { 3.70, -0.70,  0.40}, elevation = math.rad(-5.0), azimuth = math.rad( 12.0), diameter = 0.12,
                exhaust_length_ab = 0.0, exhaust_length_ab_K = 0.0, smokiness_level = 0.045, engine_number = 1 },
    },
    fires_pos = {
        [1] = { 4.30, -0.15,  0.00 }, -- engine
        [2] = { 1.70, -0.50,  0.00 }, -- fuselage tank
        [3] = { 0.90, -0.55, -1.70 }, -- left wing tank
        [4] = { 0.90, -0.55,  1.70 }, -- right wing tank
        [5] = { 0.70, -0.45, -3.30 }, -- left mid wing
        [6] = { 0.70, -0.45,  3.30 }, -- right mid wing
        [7] = {-3.80,  0.10,  0.00 }, -- tail
    },
    crew_size    = 3,
    crew_members = {
        [1] = { pilot_name = 56, ejection_seat_name = 0, drop_canopy_name = 0,
                pos = { 2.27,  0.35,  0.00}, canopy_pos = { 2.33,  0.75,  0.00},
                drop_parachute_name = "pilot_raf_parachute", role = "pilot", role_display_name = _("Pilot") },
        [2] = { pilot_name = 56, ejection_seat_name = 0, drop_canopy_name = 0,
                pos = { 1.09,  0.31,  0.00}, canopy_pos = { 1.17,  0.75,  0.00},
                drop_parachute_name = "pilot_raf_parachute", role = "navigator", role_display_name = _("Observer / Bombardier") },
        [3] = { pilot_name = 56, ejection_seat_name = 0, drop_canopy_name = 0,
                pos = { 0.08,  0.30,  0.00}, canopy_pos = { 0.02,  0.72,  0.00},
                drop_parachute_name = "pilot_raf_parachute", role = "gunner", role_display_name = _("Radio Operator / Rear Gunner") },
    },

    SingleChargeTotal = 0, CMDS_Incrementation = 0, ChaffDefault = 0, ChaffChargeSize = 0,
    FlareDefault = 0, FlareChargeSize = 0, CMDS_Edit = false,
    CanopyGeometry = { azimuth = {-160.0, 160.0}, elevation = {-50.0, 90.0} },
    Sensors  = {},
    HumanRadio = { frequency = 127.5, editable = true, minFrequency = 100.000, maxFrequency = 156.000, modulation = MODULATION_AM },

    -- 1x Type 92 7.7 mm flexible gun in the rear cockpit (7 drums of 97). No gun mesh or animation in the model:
    -- muzzle by coordinates, aft-gun scheme as on the D4Y2 / B6N2 (azimuth 180 degrees = aft).
    Guns = {
        Type92_rear({ muzzle_pos = {-0.75, 0.80, 0.00}, supply_position = {0.00, 0.30, 0.00},
                      azimuth_initial = 180.0, elevation_initial = 10.0 }),
    },

    -- Centreline station on the EDM connector Pylon_1 (the model's own fixed torpedo was removed from the EDM).
    Pylons = {
        pylon(1, 0, 0, 0, 0, {use_full_connector_position = false, connector = "Pylon_1", arg = 308, DisplayName = "Centreline"},
        {
            { CLSID = "PTO43SA_JP_TYPE91_TORPEDO", arg_value = 0.25, Type = 1, arg_increment = 0.0 },
            { CLSID = "PTO43SA_JP_TYPE99_800KG",   arg_value = 0.25 },
            { CLSID = "PTO43SA_JP_TYPE99_250KG",   arg_value = 0.25 },
            { CLSID = "PTO43SA_JP_TYPE98_250KG",   arg_value = 0.25 },
        }),
    },

    Tasks = {
        aircraft_task(AntishipStrike),
        aircraft_task(GroundAttack),
        aircraft_task(CAS),
        aircraft_task(RunwayAttack),
    },
    DefaultTask = aircraft_task(AntishipStrike),

-- ------------------------------------------------------------------------------------------------------------
-- 2. STANDARD FLIGHT MODEL (SFM) - Master Suite v2.61 (SFM v2.6 rules), no AI tuning factors
-- ------------------------------------------------------------------------------------------------------------
SFM_Data = {
    aerodynamics = {
        -- Control authority & stability derivatives (DCS convention)
        Cy0         = 0.1958, -- Zero-AoA 3D Wing Lift Coefficient (Rigorous Formulation)
        Mzalfa      = 6.0000, -- Pitch moment stability derivative (positive in DCS)
        Mzalfadt    = 1.4100, -- Pitch rate damping factor (positive in DCS)
        kjx         = 2.5764, -- Roll inertia factor
        kjz         = 0.0021, -- Yaw directional stability factor
        Czbe        = -0.0099, -- Directional weathercock side force derivative

        -- Drag & high-lift coefficients
        cx_gear     = 0.0117, -- Landing gear parasite drag increment
        cx_flap     = 0.0453, -- Landing flaps parasite drag increment
        cy_flap     = 0.4304, -- Landing flaps maximum lift increment
        cx_brk      = 0.0000, -- Airbrake / dive flap parasite drag increment

        table_data = {
            --      M     Cx0      Cya      B       B4     Omxmax  Aldop  Cymax
            [1]  = {0.00, 0.03262, 0.073, 0.07255, 0.30468, 0.026, 10.36, 0.990}, -- Static / Taxi
            [2]  = {0.08, 0.03262, 0.073, 0.07301, 0.21328, 0.179, 12.81, 1.162}, --Clean Stall Speed (Vs) / Deep Dogfight
            [3]  = {0.15, 0.03185, 0.073, 0.07422, 0.18281, 0.383, 14.31, 1.267}, -- Zoom Climb Threshold / Final Approach
            [4]  = {0.24, 0.03096, 0.075, 0.07698, 0.10664, 0.561, 15.02, 1.320}, -- Corner Speed / Optimal Sustained Turn
            [5]  = {0.34, 0.03016, 0.077, 0.08203, 0.07922, 0.638, 14.70, 1.294}, -- High Energy Combat / Peak Roll Rate
            [6]  = {0.44, 0.02965, 0.078, 0.08996, 0.06094, 0.434, 13.14, 1.122}, -- Max Level Speed (Vmax) / Fast Cruise
            [7]  = {0.55, 0.02965, 0.078, 0.10401, 0.12187, 0.204, 9.76, 0.858}, -- Dive Entry (Vne) / Heavy Control Stiffening
            [8]  = {0.65, 0.03006, 0.077, 0.12562, 0.30468, 0.096, 7.01, 0.634}, -- Wave Drag Onset (M_CR) / Roll Lockout
            [9]  = {0.75, 0.04526, 0.059, 0.16582, 1.21873, 0.051, 5.86, 0.422}, -- Transonic Drag Divergence (M_DD)
            [10] = {0.85, 0.13150, 0.040, 0.26143, 4.87490, 0.019, 4.73, 0.238}, -- Terminal Structural Shock / Safety Limit
        }, -- end of table_data
    }, -- end of aerodynamics

    -- --------------------------------------------------------------------------------------------------------
    -- 3. PISTON ENGINE & SUPERCHARGER SPECIFICATION (SFM_Data.engine, typeng = 2)
    -- --------------------------------------------------------------------------------------------------------
    engine = {
        Nominal_RPM           = 2550.0, -- Full Throttle Rated Crankshaft RPM
        Nmg                   = 22.0, -- [%] Idle RPM Percentage
        MinRUD                = 0, -- Minimum throttle state
        MaxRUD                = 1, -- Maximum throttle state
        MaksRUD               = 1.00, -- 100% Military Dry Power Position
        ForsRUD               = 1.00, -- Emergency War Power (WEP) Position
        typeng                = 2, -- [enum] 2 = Piston engine with propeller dynamics
        type                  = "Piston", -- Canonical DCS SFM piston engine type
        Startup_Prework       = 12, -- Cranking duration before ignition
        Startup_RPMs          = { {0, 0}, {1, 66}, {4.6, 66}, {5, 300}, {5.5, 450}, {7, 500}, {9, 800}, {12, 900} },
        Startup_Ignition_Time = 7, -- Seconds to cylinder firing catch
        Shutdown_Duration     = 6.8, -- Spindown duration in seconds
        cylinder_firing_order = {1, 10, 5, 14, 9, 4, 13, 8, 3, 12, 7, 2, 11, 6},

        -- Mechanical & Thermodynamic Engine Dimensions
        Displ                 = 27.90, -- [L] Engine displacement in liters
        Stroke                = 0.150, -- [m] Piston stroke in meters
        V_pist_0              = 12.75, -- [m/s] Mean linear piston velocity at nominal METO RPM
        k_Eps                 = 6.70, -- Geometric cylinder compression ratio
        k_gearbox             = 1.46, -- Engine/propeller gearbox reduction ratio

        -- Supercharger & Intake Manifold Pressure Regulation
        hMaxEng               = 4.5, -- 2026-12-06: [km] altitud critica del Sakae 12 segun la hoja (antes 3.0)
        k_boost               = 1.25, -- Supercharger boost stage multiplier
        k_cfug                = 0.0015, -- Centrifugal compressor pressure rise factor
        k_vel                 = 0.012, -- Intake ram air recovery factor
        k_adiab_1             = 0.0230, -- Supercharger Stage 1 charge heating coefficient
        k_adiab_2             = 0.0450, -- Supercharger Stage 2 charge heating coefficient
        k_after_cool          = 0.000, -- Engine intercooling booster efficiency (v2.6 by supercharger type)
        MAX_Manifold_P_1      = 120000, -- [Pa] Max continuous/METO manifold pressure
        MAX_Manifold_P_2      = 127990, -- [Pa] Military dry takeoff manifold pressure
        MAX_Manifold_P_3      = 127990, -- [Pa] WEP wet emergency manifold pressure

        -- Deactivation of Linear Power Derivatives (Dynamic Simulation Enforcement)
        dpdh_m                = 1800, -- [Pa/m] 
        dpdh_f                = 1800, -- [Pa/m] 
        cemax                 = 0.37, -- [kg/s] Fuel consumption parameter
        cefor                 = 0.37, -- [kg/s] WEP fuel consumption parameter

        -- Thrust Table (Mach vs Available Thrust Pmax/Pfor in Newtons)
        table_data = {
            --      M     Pmax (N)   
            [1]  = {0.00, 7604.4}, -- Static Takeoff Thrust
            [2]  = {0.08, 7231.1}, -- Takeoff Roll
            [3]  = {0.15, 6844.0}, -- Climb Accel
            [4]  = {0.24, 6372.5}, -- Combat Climb
            [5]  = {0.34, 5893.4}, -- Fast Cruise
            [6]  = {0.44, 5422.0}, -- Near Vne
            [7]  = {0.55, 5003.7}, -- High Speed Dive
            [8]  = {0.65, 4722.4}, -- Dive Compressibility
            [9]  = {0.75, 4539.9}, -- Transonic Buffeting
            [10] = {0.85, 3596.9}, -- Propeller Windmilling Limit
        }, -- end of engine table_data

        -- Cooling, Friction & Governor Dynamics
        dcx_eng               = 0.018, -- Engine cooling and momentum intake drag
        Nu_0                  = 1.20, -- Propeller static thrust coefficient at V=0
        Nu_1                  = 0.87, -- Propeller advance ratio (J) decay coefficient
        Nu_2                  = 0.0010, -- Helical tip Mach shock loss coefficient
        N_indic_0             = 740000, -- 2026-12-06: Sakae 12 de la hoja v2.7 (antes 575837, recortado)
        N_fr_0                = 0.0521, -- 2026-12-06: v2.6: ED friction x N_indic_0/1023040
        N_fr_1                = 0.0145, -- 2026-12-06: v2.6: ED friction x N_indic_0/1023040
        P_oil                 = 495438, -- [Pa] Engine oil operating pressure
        k_oil                 = 0.00004, -- Oil viscosity shearing resistance
        k_piston              = 3000, -- IMEP piston velocity scaler
        k_reg                 = 0.0050, -- Constant-speed governor tracking gain
        prop_direction        = 1, -- Propeller rotation direction from Engine_Database
        Init_Mom              = 220, -- [N*m] Starter cranking torque
        D_prop                = 3.05, -- [m] Propeller disc tip-to-tip diameter
        MOI_prop              = 32.0, -- [kg*m^2] Propeller polar mass moment of inertia
        prop_pitch_min        = 20.0, -- [deg] Fine pitch limit for takeoff
        prop_pitch_max        = 50.0, -- [deg] Coarse pitch limit for dive/cruise
        prop_pitch_feather    = 85.0, -- [deg] Feathered streamlined pitch angle
        prop_blades_count     = 3, -- Propeller blade count

    }, -- end of engine
}, -- end of SFM_Data

-- Damage model: 33 collision shells (b5n2_collision.edm) and 23 X-Ray innards (b5n2_XRay.edm). Every innard in the
-- X-Ray EDM must be listed here. Table taken from the Modpack B6N2 Jill (same shell names and innards); the
-- collision and X-Ray were moved onto the Kate model for this standalone.
Damage = verbose_to_dmg_properties({
    -- =========================================================================
    -- 1. NOSE & ENGINE COMPARTMENT
    -- =========================================================================
    ["NOSE_BOTTOM"] = {
        critical_damage = 5.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 2.5, skin = "Aluminum", thickness = 0.0012, spar = "Truss"},
        children = {"ENGINE"},
        radiator = {critical_damage = 1.2, volume = 0.25},
        innards = {
            -- 11: Chin Oil Radiator
            { id = "XEng0OilRadiator0", skin = "Steel", wall = 0.003 },
        },
    },
    ["NOSE_LEFT_SIDE"] = {
        critical_damage = 4.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 2.0, skin = "Aluminum", thickness = 0.0010},
    },
    ["NOSE_RIGHT_SIDE"] = {
        critical_damage = 4.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 2.0, skin = "Aluminum", thickness = 0.0010},
    },
    ["ENGINE"] = {
        critical_damage = 6.5,
        args = {-1},
        damage_boundary = 0.10,
        droppable = false,
        refractory = false,
        construction = {durability = 3.5, skin = "Steel", thickness = 0.008, spar = "Rod"},
        children = {"ROTOR"},
        failures = {
            { "ENG0_OIL_RADIATOR_0_PIERCED", 0.60 },
            { "ENG0_OIL_HOSE_0_LEAK",        0.40 },
            { "ENG0_JAMMED",                 0.15 },
        },
        innards = {
            -- 10: Crankcase & Radial Cylinder Block
            { id = "XEng0Case",          skin = "CastIron", wall = 0.020 },
            -- 12: Main Oil Reservoir
            { id = "XEng0OilTank0",      skin = "Aluminum", wall = 0.004 },
            -- 13: Mechanical Supercharger
            { id = "XEng0Supercharger",  skin = "Steel",    wall = 0.006 },
        },
    },
    ["ROTOR"] = {
        critical_damage = 2.5,
        args = {-1},
        droppable = false,
        construction = {durability = 1.8, skin = "Steel", thickness = 0.004, spar = "Rod"},
    },

    -- =========================================================================
    -- 2. COCKPIT & FUSELAGE STATIONS
    -- =========================================================================
    ["COCKPIT"] = {
        critical_damage = 4.0,
        args = {-1},
        damage_boundary = 0.25,
        droppable = false,
        construction = {durability = 2.2, skin = "Glass", thickness = 0.004, spar = "Truss"},
        innards = {
            -- 1: Pilot Armor Plate
            { id = "XArmor00", skin = "Steel", wall = 0.012 },
            -- 2 & 3: Pilot Body and Head
            { id = "XCrew0" },
            { id = "XCrew0H" },
        },
    },
    ["FUSELAGE_LEFT_SIDE"] = {
        critical_damage = 7.0,
        args = {-1},
        damage_boundary = 0.25,
        droppable = false,
        construction = {durability = 3.5, skin = "Aluminum", thickness = 0.0015, spar = "Truss"},
        children = {"NOSE_LEFT_SIDE", "COCKPIT", "WING_L_IN", "TAIL_LEFT_SIDE"},
        fuel_tank = {critical_damage = 2.0, volume = 280.0, integrity_loss_rate = 0.50},
        failures = {
            { "FUEL_TANK_03_MINOR_LEAK",  0.40 },
            { "FUEL_TANK_03_MEDIUM_LEAK", 0.25 },
            { "FUEL_TANK_03_MAJOR_LEAK",  0.15 },
            { "FUEL_TANK_03_FIRE",        0.20 },
            { "FUEL_TANK_03_EXPLODED",    0.05 },
        },
        innards = {
            -- 4 & 5: Observer / Navigator
            { id = "XCrew1" },
            { id = "XCrew1H" },
            -- 6 & 7: Dorsal Gunner / Radio Operator
            { id = "XCrew2" },
            { id = "XCrew2H" },
            -- 14: Fuselage Ventral Fuel Tank (280 L)
            { id = "XFuelTank0",         skin = "Rubber",   wall = 0.036, lining = "FoamFilledRubber", plenum = 0.65 },
            -- 8 & 9: Longitudinal Primary Flight Control Linkages
            { id = "XCtrlLineElevator",  skin = "Steel",    wall = 0.002, plenum = 0.001 },
            { id = "XCtrlLineRudder",    skin = "Steel",    wall = 0.002, plenum = 0.001 },
        },
    },
    ["FUSELAGE_RIGHT_SIDE"] = {
        critical_damage = 7.0,
        args = {-1},
        damage_boundary = 0.25,
        droppable = false,
        construction = {durability = 3.5, skin = "Aluminum", thickness = 0.0015, spar = "Truss"},
        children = {"NOSE_RIGHT_SIDE", "WING_R_IN", "TAIL_RIGHT_SIDE"},
    },

    -- =========================================================================
    -- 3. PORT (LEFT) WING & CONTROL SURFACES
    -- =========================================================================
    ["WING_L_IN"] = {
        critical_damage = 10.0,
        args = {-1},
        damage_boundary = 0.15,
        droppable = false,
        construction = {durability = 4.5, skin = "Aluminum", thickness = 0.0015, spar = "FlangeBeam"},
        children = {"WING_L_CENTER", "FLAP_L", "WHEEL_L"},
        fuel_tank = {critical_damage = 2.5, volume = 450.0, integrity_loss_rate = 0.55},
        failures = {
            { "FUEL_TANK_00_MINOR_LEAK",  0.45 },
            { "FUEL_TANK_00_MEDIUM_LEAK", 0.30 },
            { "FUEL_TANK_00_MAJOR_LEAK",  0.20 },
            { "FUEL_TANK_00_FIRE",        0.25 },
            { "FUEL_TANK_00_EXPLODED",    0.05 },
        },
        innards = {
            -- 20: Inboard Left Wing Main Spar
            { count = 2, durability = 1.30, id = "XSparWLHIn", plenum = 0.25, skin = "Aluminum", wall = 0.012 },
            -- 15: Left Inner Wing Fuel Tank (450 L)
            { id = "XFuelTank1", skin = "Rubber", wall = 0.036, lining = "FoamFilledRubber", plenum = 0.70 },
        },
    },
    ["WING_L_CENTER"] = {
        critical_damage = 8.5,
        args = {-1},
        damage_boundary = 0.15,
        droppable = false,
        construction = {durability = 3.8, skin = "Aluminum", thickness = 0.0012, spar = "FlangeBeam"},
        children = {"WING_L_OUT"},
    },
    ["WING_L_OUT"] = {
        critical_damage = 6.0,
        args = {-1},
        damage_boundary = 0.15,
        droppable = false,
        construction = {durability = 2.8, skin = "Aluminum", thickness = 0.0010, spar = "FlangeBeam"},
        children = {"AILERON_L"},
        innards = {
            -- 21: Outboard Left Wing Spar
            { count = 2, durability = 0.90, id = "XSparWLHOut", plenum = 0.20, skin = "Aluminum", wall = 0.008 },
        },
    },
    ["AILERON_L"] = {
        critical_damage = 2.0,
        args = {-1},
        damage_boundary = 0.50,
        droppable = false,
        construction = {durability = 0.8, skin = "Fabric", thickness = 0.0005, spar = "Truss"},
    },
    ["FLAP_L"] = {
        critical_damage = 3.0,
        args = {-1},
        damage_boundary = 0.50,
        droppable = false,
        construction = {durability = 1.4, skin = "Aluminum", thickness = 0.0010, spar = "Truss"},
    },

    -- =========================================================================
    -- 4. STARBOARD (RIGHT) WING & CONTROL SURFACES
    -- =========================================================================
    ["WING_R_IN"] = {
        critical_damage = 10.0,
        args = {-1},
        damage_boundary = 0.15,
        droppable = false,
        construction = {durability = 4.5, skin = "Aluminum", thickness = 0.0015, spar = "FlangeBeam"},
        children = {"WING_R_CENTER", "FLAP_R", "WHEEL_R"},
        fuel_tank = {critical_damage = 2.5, volume = 450.0, integrity_loss_rate = 0.55},
        failures = {
            { "FUEL_TANK_01_MINOR_LEAK",  0.45 },
            { "FUEL_TANK_01_MEDIUM_LEAK", 0.30 },
            { "FUEL_TANK_01_MAJOR_LEAK",  0.20 },
            { "FUEL_TANK_01_FIRE",        0.25 },
            { "FUEL_TANK_01_EXPLODED",    0.05 },
        },
        innards = {
            -- 22: Inboard Right Wing Main Spar
            { count = 2, durability = 1.30, id = "XSparWRHIn", plenum = 0.25, skin = "Aluminum", wall = 0.012 },
            -- 16: Right Inner Wing Fuel Tank (450 L)
            { id = "XFuelTank2", skin = "Rubber", wall = 0.036, lining = "FoamFilledRubber", plenum = 0.70 },
        },
    },
    ["WING_R_CENTER"] = {
        critical_damage = 8.5,
        args = {-1},
        damage_boundary = 0.15,
        droppable = false,
        construction = {durability = 3.8, skin = "Aluminum", thickness = 0.0012, spar = "FlangeBeam"},
        children = {"WING_R_OUT"},
    },
    ["WING_R_OUT"] = {
        critical_damage = 6.0,
        args = {-1},
        damage_boundary = 0.15,
        droppable = false,
        construction = {durability = 2.8, skin = "Aluminum", thickness = 0.0010, spar = "FlangeBeam"},
        children = {"AILERON_R"},
        innards = {
            -- 23: Outboard Right Wing Spar
            { count = 2, durability = 0.90, id = "XSparWRHOut", plenum = 0.20, skin = "Aluminum", wall = 0.008 },
        },
    },
    ["AILERON_R"] = {
        critical_damage = 2.0,
        args = {-1},
        damage_boundary = 0.50,
        droppable = false,
        construction = {durability = 0.8, skin = "Fabric", thickness = 0.0005, spar = "Truss"},
    },
    ["FLAP_R"] = {
        critical_damage = 3.0,
        args = {-1},
        damage_boundary = 0.50,
        droppable = false,
        construction = {durability = 1.4, skin = "Aluminum", thickness = 0.0010, spar = "Truss"},
    },

    -- =========================================================================
    -- 5. TAIL UNIT & EMPENNAGE SURFACES
    -- =========================================================================
    ["TAIL_LEFT_SIDE"] = {
        critical_damage = 5.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 2.5, skin = "Aluminum", thickness = 0.0010},
        children = {"TAIL"},
    },
    ["TAIL_RIGHT_SIDE"] = {
        critical_damage = 5.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 2.5, skin = "Aluminum", thickness = 0.0010},
    },
    ["TAIL"] = {
        critical_damage = 7.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 3.0, skin = "Aluminum", thickness = 0.0012, spar = "Truss"},
        children = {"FIN_L_BOTTOM", "STABILIZER_L_IN", "STABILIZER_R_IN", "WHEEL_REAR"},
        innards = {
            -- 17: Vertical Fin Internal Keel Spar
            { id = "XSparKeelIn", plenum = 0.25, skin = "Aluminum", wall = 0.005 },
        },
    },
    ["FIN_L_BOTTOM"] = {
        critical_damage = 5.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 2.0, skin = "Aluminum", thickness = 0.0010, spar = "FlangeBeam"},
        children = {"FIN_L_TOP", "RUDDER"},
    },
    ["FIN_L_TOP"] = {
        critical_damage = 3.5,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 1.5, skin = "Aluminum", thickness = 0.0008, spar = "FlangeBeam"},
    },
    ["RUDDER"] = {
        critical_damage = 2.0,
        args = {-1},
        damage_boundary = 0.50,
        droppable = false,
        construction = {durability = 0.8, skin = "Fabric", thickness = 0.0005, spar = "Truss"},
    },
    ["STABILIZER_L_IN"] = {
        critical_damage = 4.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 2.0, skin = "Aluminum", thickness = 0.0010, spar = "FlangeBeam"},
        children = {"STABILIZER_L_OUT", "ELEVATOR_L"},
        innards = {
            -- 18: Horizontal Left Stabilizer Inboard Spar
            { id = "XSparStabLHIn", skin = "Aluminum", wall = 0.005 },
        },
    },
    ["STABILIZER_L_OUT"] = {
        critical_damage = 3.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 1.5, skin = "Aluminum", thickness = 0.0008, spar = "FlangeBeam"},
    },
    ["ELEVATOR_L"] = {
        critical_damage = 2.0,
        args = {-1},
        damage_boundary = 0.50,
        droppable = false,
        construction = {durability = 0.8, skin = "Fabric", thickness = 0.0005, spar = "Truss"},
    },
    ["STABILIZER_R_IN"] = {
        critical_damage = 4.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 2.0, skin = "Aluminum", thickness = 0.0010, spar = "FlangeBeam"},
        children = {"STABILIZER_R_OUT", "ELEVATOR_R"},
        innards = {
            -- 19: Horizontal Right Stabilizer Inboard Spar
            { id = "XSparStabRHIn", skin = "Aluminum", wall = 0.005 },
        },
    },
    ["STABILIZER_R_OUT"] = {
        critical_damage = 3.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 1.5, skin = "Aluminum", thickness = 0.0008, spar = "FlangeBeam"},
    },
    ["ELEVATOR_R"] = {
        critical_damage = 2.0,
        args = {-1},
        damage_boundary = 0.50,
        droppable = false,
        construction = {durability = 0.8, skin = "Fabric", thickness = 0.0005, spar = "Truss"},
    },

    -- =========================================================================
    -- 6. UNDERCARRIAGE (LANDING GEAR)
    -- =========================================================================
    ["WHEEL_L"] = {
        critical_damage = 3.5,
        args = {-1},
        damage_boundary = 1.0,
        droppable = false,
        refractory = true,
        construction = {durability = 2.2, skin = "Steel", thickness = 0.005, spar = "Rod"},
    },
    ["WHEEL_R"] = {
        critical_damage = 3.5,
        args = {-1},
        damage_boundary = 1.0,
        droppable = false,
        refractory = true,
        construction = {durability = 2.2, skin = "Steel", thickness = 0.005, spar = "Rod"},
    },
    ["WHEEL_REAR"] = {
        critical_damage = 2.0,
        args = {-1},
        damage_boundary = 1.0,
        droppable = false,
        refractory = true,
        construction = {durability = 1.5, skin = "Steel", thickness = 0.003, spar = "Rod"},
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

add_aircraft(b5n2)
