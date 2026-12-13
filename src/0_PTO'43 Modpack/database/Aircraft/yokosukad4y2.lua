-- ============================================================================================================
-- [PTO '43] Yokosuka D4Y2 Suisei Model 12 "Judy"  -  AI aircraft definition
-- SFM: DCS_WWII_SFM_Master_Suite v2.5 formulas (D4Y3 row geometry, D4Y2 weights/speeds, Atsuta 32)
-- AI calibration: ESTIMATED from the Ki-61 factors (power x0.62, Cx0 x0.62) - NOT flight-tested yet
-- Damage cells match yokosukad4y2_collision.edm; lights layout taken from b6n1jill.lua
-- Positions are in DCS axes (x forward, y up, z right), measured on D4Y2_judy_crew_v23
-- ============================================================================================================
local _ = _ or function(str) return str end
local CAT_GUN_MOUNT      = CAT_GUN_MOUNT or 8
local WSTYPE_PLACEHOLDER = WSTYPE_PLACEHOLDER or 0

-- Gun mounts. Shell PTO_77mm_Type97 is declared in PTO43_aircraft_ammo.lua
local function d4y2_mount(tbl, name, count, rate, burst, aft)
    tbl.category = CAT_GUN_MOUNT
    tbl.name     = name
    tbl.supply   = { shells = {"PTO_77mm_Type97", "PTO_77mm_Type97_INC"}, mixes = {{1, 2}}, count = count }
    tbl.gun      = { max_burst_length = burst, rates = {rate}, recoil_coeff = 1.0, barrels_count = 1 }
    tbl.ejector_pos             = {0.0, -0.1, 0.0}
    tbl.ejector_dir             = {0, -1, 0}
    tbl.supply_position         = tbl.supply_position or {0, 0, 0}
    tbl.aft_gun_mount           = aft
    tbl.effective_fire_distance = 800
    tbl.drop_cartridge          = 204
    tbl.azimuth_initial         = tbl.azimuth_initial or 0     -- DEGREES
    tbl.elevation_initial       = tbl.elevation_initial or 0
    tbl.effects                 = { { name = "FireEffect", arg = 350 }, { name = "SmokeEffect" } }
    return declare_weapon(tbl)
end
local function Type97_nose(tbl) return d4y2_mount(tbl, "PTO_D4Y2_Type97_Nose", 400, 900, 140, false) end
local function Type92_rear(tbl) return d4y2_mount(tbl, "PTO_D4Y2_Type92_Rear", 582, 600, 97, true) end

yokosukad4y2 = {
    Name        = "yokosukad4y2",
    DisplayName = _("[PTO43] Yokosuka D4Y2 -Judy-"),
    Picture     = "yokosukad4y2.png",
    Rate        = 40,
    Shape       = "yokosukad4y2",          -- Shapes/aircraft/yokosukad4y2.edm
    XRayShape   = "yokosukad4y2_X-Ray",
    propellorShapeType  = "3ARG_PROC_BLUR",   -- blur drawn on PROP_LOCATOR_0 of the EDM
    propellorShapeName  = "d4y2_blade.FBX",   -- one blade, +Y radial
    propellorShapeBlurX = 1.0,
    shape_table_data = {
        {
            file = "yokosukad4y2", life = 15, vis = 3, desrt = "genF-oblomoki", fire = {300, 2},
            username = "yokosukad4y2", index = WSTYPE_PLACEHOLDER,
            classname = "lLandPlane", positioning = "BYNORMAL", drawonmap = true,
        },
        { name = "genF-oblomoki", file = "genF-oblomoki", fire = {240, 2} },
    },
    mapclasskey = "P0091000027",
    attribute   = {wsType_Air, wsType_Airplane, wsType_Intruder, WSTYPE_PLACEHOLDER, "Strategic bombers"},
    Categories  = {},
    Countries   = {"Japan"},
    -- FIX v1.4: "Runway" no es una categoria de pista de barco valida en DCS; invalidaba la
    -- lista y el Judy no podia despegar de cubierta. Mismo arreglo que el B6N1 Jill.
    LandRWCategories = {
        [1] = { Name = "AircraftCarrier" },
        [2] = { Name = "AircraftCarrier With Arresting Gear" },
    },
    TakeOffRWCategories = {
        [1] = { Name = "AircraftCarrier" },
        [2] = { Name = "AircraftCarrier With Catapult" },
    },

-- ------------------------------------------------------------------------------------------------------------
-- 1. PRIMARY GENERAL & AI PARAMETERS (chart v2.5 output)
-- ------------------------------------------------------------------------------------------------------------
M_empty                 = 2640, -- [kg] Operational empty weight
M_nominal               = 3840, -- [kg] Standard combat flight weight
M_max                   = 4657, -- [kg] Maximum permissible takeoff weight (MTOW)
M_fuel_max              = 980, -- [kg] Full internal fuel capacity mass
wing_area               = 23.60, -- [m^2] Reference wing gross planform area
wing_span               = 11.50, -- [m] Tip-to-tip wingspan
wing_type               = 0, -- [enum] 0 = Straight / Trapezoidal wing
length                  = 10.22, -- [m] Overall fuselage length
height                  = 3.88, -- [m] Ground parked height

-- Flight Test & AI Operational Airspeeds (TAS / CAS)
V_max_sea_level         = 250, -- [m/s] Maximum level speed at sea level (TAS)
V_max_h                 = 212, -- [m/s] Maximum level speed at critical supercharger altitude (TAS)
V_max_altitude          = 212, -- [m/s] Backward compatibility alias for V_max_h
V_opt                   = 90.3, -- [m/s] Optimal cruise speed (0.65 * V_max_sea_level)
V_take_off              = 56.0, -- [m/s] Takeoff rotation airspeed
V_land                  = 60.7, -- [m/s] Landing approach airspeed
Vy_max                  = 13.5, -- [m/s] Initial sea-level rate of climb
H_max                   = 10700, -- [m] Service ceiling
Mach_max                = 0.71, -- Maximum permissible dive Mach limit

-- Static Thrust Ratings for AI & Catapult Calculation (Froude Momentum T0 in kgf)
thrust_sum_max          = 1177, -- [kgf] Maximum military static thrust for AI & catapult calculation
thrust_sum_ab           = 1177, -- [kgf] Identical to thrust_sum_max (no afterburner)

CAS_min                 = 40.4, -- [m/s] Minimum safe calibrated airspeed
Ny_min                  = -2.5, -- Minimum allowable G factor
Ny_max                  = 5.2, -- Maximum structural G limit for AI
wing_root_chord         = 2.67, -- [m] Theoretical centerline/root chord
wing_tip_chord          = 1.20, -- [m] Tip chord
wing_sweep              = 0.0, -- [deg] Quarter-chord sweep angle
tand_gear_max           = 0.577, -- Gear suspension deflection parameter

    average_fuel_consumption = 0.302,
    has_afteburner           = false,
    has_speedbrake           = false,       -- dive brakes are not animated in the model yet
    main_gear_pos            = {  0.40, -2.31, 2.37 },
    nose_gear_pos            = { -5.76, -0.94, 0.00 },   -- tail wheel
    nose_gear_wheel_diameter = 0.30,
    main_gear_wheel_diameter = 0.62,
    wing_tip_pos             = { -0.30, -0.30, 5.75 },
    AOA_take_off             = 0.14,
    bank_angle_max           = 60,
    flaps_maneuver           = 1.0,         -- AI-TKO: take-off/manoeuvre flaps for the AI
    range                    = 1465,
    Ny_max_e                 = 6,
    stores_number            = 5,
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
        [1] = { pos = {1.50, -0.42, -0.55}, elevation = math.rad(-5.0), azimuth = math.rad(-12.0), diameter = 0.12,
                exhaust_length_ab = 0.0, exhaust_length_ab_K = 0.0, smokiness_level = 0.045, engine_number = 1 },
        [2] = { pos = {1.50, -0.42,  0.55}, elevation = math.rad(-5.0), azimuth = math.rad( 12.0), diameter = 0.12,
                exhaust_length_ab = 0.0, exhaust_length_ab_K = 0.0, smokiness_level = 0.045, engine_number = 1 },
    },
    fires_pos = {
        [1] = {  2.20, -0.20,  0.00 }, -- engine
        [2] = {  0.30, -0.30,  0.00 }, -- fuselage tank
        [3] = {  0.00, -0.45, -1.20 }, -- left wing root tank
        [4] = {  0.00, -0.45,  1.20 }, -- right wing root tank
        [5] = { -0.20, -0.45, -2.40 },
        [6] = { -0.20, -0.45,  2.40 },
        [7] = { -4.50,  0.00,  0.00 }, -- tail
    },
    crew_size    = 2,
    crew_members = {
        [1] = { pilot_name = "pilot_bf109", ejection_seat_name = 0, drop_canopy_name = "F6F5_Canopy",
                pos = { 0.00, 0.45, 0.00}, canopy_pos = { 0.00, 0.75, 0.00},
                drop_parachute_name = "pilot_bf109_parachute", role = "pilot", role_display_name = _("Pilot") },
        [2] = { pilot_name = "pilot_bf109", ejection_seat_name = 0, drop_canopy_name = 0,
                pos = {-1.42, 0.55, 0.00}, canopy_pos = {-1.42, 0.85, 0.00},
                drop_parachute_name = "pilot_bf109_parachute", role = "gunner", role_display_name = _("Rear Gunner / Radio Operator") },
    },

    SingleChargeTotal = 0, CMDS_Incrementation = 0, ChaffDefault = 0, ChaffChargeSize = 0,
    FlareDefault = 0, FlareChargeSize = 0, CMDS_Edit = false,
    CanopyGeometry = { azimuth = {-160.0, 160.0}, elevation = {-50.0, 90.0} },
    Sensors  = {},
    HumanRadio = { frequency = 127.5, editable = true, minFrequency = 100.000, maxFrequency = 156.000, modulation = MODULATION_AM },

    -- 2x Type 97 7.7 mm synchronized in the nose, 1x Type 92 7.7 mm flexible rear (muzzles by coordinates)
    Guns = {
        Type97_nose({ muzzle_pos = { 2.20, 0.24, -0.18}, supply_position = {1.20, 0.10, -0.20} }),
        Type97_nose({ muzzle_pos = { 2.20, 0.24,  0.18}, supply_position = {1.20, 0.10,  0.20} }),
        Type92_rear({ muzzle_pos = {-2.62, 0.79,  0.01}, supply_position = {-1.60, 0.40, 0.00},
                      azimuth_initial = 180.0, elevation_initial = 15.0 }),
    },

    -- Station 1 = internal bomb bay (centerline). EDM connectors Pylon1..Pylon3.
    Pylons = {
        pylon(1, 0, 0.20, -0.82,  0.00, {use_full_connector_position = true, connector = "Pylon1", arg = 308, DisplayName = "Bomb bay"},
        {
            { CLSID = "PTO_JP_TYPE2_500KG",  arg_value = 0.25 },
            { CLSID = "PTO_JP_TYPE98_250KG", arg_value = 0.25 },
        }),
        pylon(2, 0, 0.00, -0.68, -3.00, {use_full_connector_position = true, connector = "Pylon2", arg = 309, DisplayName = "Wing L"},
        {
            { CLSID = "PTO_JP_TYPE97_60KG", arg_value = 0.25 },
            { CLSID = "PTO_JP_TYPE97_30KG", arg_value = 0.25 },
        }),
        pylon(3, 0, 0.00, -0.68,  3.00, {use_full_connector_position = true, connector = "Pylon3", arg = 310, DisplayName = "Wing R"},
        {
            { CLSID = "PTO_JP_TYPE97_60KG", arg_value = 0.25 },
            { CLSID = "PTO_JP_TYPE97_30KG", arg_value = 0.25 },
        }),
    },

    Tasks = {
        aircraft_task(GroundAttack),
        aircraft_task(CAS),
        aircraft_task(RunwayAttack),
        aircraft_task(AntishipStrike),
        aircraft_task(Reconnaissance),
    },
    DefaultTask = aircraft_task(AntishipStrike),

-- ------------------------------------------------------------------------------------------------------------
-- 2. STANDARD FLIGHT MODEL (SFM) AERODYNAMICS (SFM_Data.aerodynamics)
-- ------------------------------------------------------------------------------------------------------------
SFM_Data = {
    aerodynamics = {
        -- Control authority & stability derivatives (DCS convention)
        Cy0         = 0.1588, -- Zero-AoA 3D Wing Lift Coefficient (Rigorous Formulation)
        Mzalfa      = 4.8000, -- Pitch moment stability derivative (positive in DCS)
        Mzalfadt    = 1.1280, -- Pitch rate damping factor (positive in DCS)
        kjx         = 2.1539, -- Roll inertia factor
        kjz         = 0.0013, -- Yaw directional stability factor
        Czbe        = -0.0159, -- Directional weathercock side force derivative

        -- Drag & high-lift coefficients
        cx_gear     = 0.0176, -- Landing gear parasite drag increment
        cx_flap     = 0.0520, -- Landing flaps parasite drag increment
        -- AI-TKO: flap lift x1.5 for AI take-off (chart 0.3998)
        cy_flap     = 0.5997, -- Landing flaps maximum lift increment
        cx_brk      = 0.0700, -- Airbrake / dive flap parasite drag increment

        table_data = {
            --      M     Cx0      Cya      B       B4     Omxmax  Aldop  Cymax
            [1]  = {0.00, 0.02502, 0.070, 0.08248, 0.45171, 0.055, 10.22, 0.897}, -- Static / Taxi
            [2]  = {0.08, 0.02502, 0.070, 0.08302, 0.31620, 0.386, 12.54, 1.053}, --Clean Stall Speed (Vs) / Deep Dogfight
            [3]  = {0.15, 0.02444, 0.070, 0.08438, 0.27103, 0.826, 13.94, 1.148}, -- Zoom Climb Threshold / Final Approach
            [4]  = {0.24, 0.02376, 0.072, 0.08753, 0.15810, 1.212, 14.61, 1.196}, -- Corner Speed / Optimal Sustained Turn
            [5]  = {0.34, 0.02315, 0.074, 0.09327, 0.11744, 1.377, 14.31, 1.172}, -- High Energy Combat / Peak Roll Rate
            [6]  = {0.44, 0.02274, 0.077, 0.10229, 0.09034, 1.201, 12.39, 1.017}, -- Max Level Speed (Vmax) / Fast Cruise
            [7]  = {0.55, 0.02274, 0.078, 0.11826, 0.18068, 1.003, 9.23, 0.778}, -- Dive Entry (Vne) / Heavy Control Stiffening
            [8]  = {0.65, 0.02282, 0.074, 0.14283, 0.45171, 0.702, 7.04, 0.574}, -- Wave Drag Onset (M_CR) / Roll Lockout
            [9]  = {0.75, 0.03126, 0.057, 0.18854, 1.80684, 0.375, 5.97, 0.383}, -- Transonic Drag Divergence (M_DD)
            [10] = {0.85, 0.09318, 0.038, 0.29724, 7.22738, 0.140, 4.88, 0.215}, -- Terminal Structural Shock / Safety Limit
        }, -- end of table_data
    }, -- end of aerodynamics

    -- --------------------------------------------------------------------------------------------------------
    -- 3. PISTON ENGINE & SUPERCHARGER SPECIFICATION (SFM_Data.engine, typeng = 2)
    -- --------------------------------------------------------------------------------------------------------
    engine = {
        Nominal_RPM           = 2800.0, -- Full Throttle Rated Crankshaft RPM
        Nmg                   = 24.0, -- [%] Idle RPM Percentage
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
        cylinder_firing_order = {1, 8, 5, 10, 3, 7, 6, 11, 2, 9, 4, 12},

        -- Mechanical & Thermodynamic Engine Dimensions
        Displ                 = 33.90, -- [L] Engine displacement in liters
        Stroke                = 0.160, -- [m] Piston stroke in meters
        V_pist_0              = 14.93, -- [m/s] Mean linear piston velocity at nominal METO RPM
        k_Eps                 = 7.00, -- Geometric cylinder compression ratio
        k_gearbox             = 1.69, -- Engine/propeller gearbox reduction ratio

        -- Supercharger & Intake Manifold Pressure Regulation
        hMaxEng               = 5.0, -- [km] Critical full-throttle altitude
        k_boost               = 1.40, -- Supercharger boost stage multiplier
        k_cfug                = 0.0015, -- Centrifugal compressor pressure rise factor
        k_vel                 = 0.017, -- Intake ram air recovery factor
        k_adiab_1             = 0.023, -- Supercharger Stage 1 charge heating coefficient
        k_adiab_2             = 0.045, -- Supercharger Stage 2 charge heating coefficient
        k_after_cool          = 0, -- Engine intercooling booster efficiency
        MAX_Manifold_P_1      = 130000, -- [Pa] Max continuous/METO manifold pressure
        MAX_Manifold_P_2      = 145000, -- [Pa] Military dry takeoff manifold pressure
        MAX_Manifold_P_3      = 145000, -- [Pa] WEP wet emergency manifold pressure

        -- Deactivation of Linear Power Derivatives (Dynamic Simulation Enforcement)
        dpdh_m                = 1800, -- [Pa/m] 
        dpdh_f                = 1800, -- [Pa/m] 
        cemax                 = 0.37, -- [kg/s] Fuel consumption parameter
        cefor                 = 0.37, -- [kg/s] WEP fuel consumption parameter

        -- Thrust Table (Mach vs Available Thrust Pmax/Pfor in Newtons)
        table_data = {
            --      M     Pmax (N)   
            [1]  = {0.00, 11547.3}, -- Static Takeoff Thrust
            [2]  = {0.08, 10980.4}, -- Takeoff Roll
            [3]  = {0.15, 10392.6}, -- Climb Accel
            [4]  = {0.24, 9676.7}, -- Combat Climb
            [5]  = {0.34, 8949.2}, -- Fast Cruise
            [6]  = {0.44, 8233.2}, -- Near Vne
            [7]  = {0.55, 7598.1}, -- High Speed Dive
            [8]  = {0.65, 7170.9}, -- Dive Compressibility
            [9]  = {0.75, 6893.8}, -- Transonic Buffeting
            [10] = {0.85, 5461.9}, -- Propeller Windmilling Limit
        }, -- end of engine table_data

        -- Cooling, Friction & Governor Dynamics
        dcx_eng               = 0.015, -- Engine cooling and momentum intake drag
        Nu_0                  = 1.2, -- Propeller static thrust coefficient at V=0
        Nu_1                  = 0.89, -- Propeller advance ratio (J) decay coefficient
        Nu_2                  = 0.0009, -- Helical tip Mach shock loss coefficient
        -- SFM v2.6 2026-12-02: sustituye la calibracion AI-CAL anterior (recortes de potencia y Cx0). Ver claude/sfm-ia-auditoria-estilo-ed.md
        N_indic_0             = 1013000, -- FIX v1.4: [W] Atsuta 32 1377 CV de la hoja v2.7 (antes 652433, la mitad)
        N_fr_0                = 0.0713, -- FIX v1.4: 0.072 x N_indic_0 / 1023040
        N_fr_1                = 0.0198, -- FIX v1.4: 0.020 x N_indic_0 / 1023040
        P_oil                 = 495438, -- [Pa] Engine oil operating pressure
        k_oil                 = 0.00004, -- Oil viscosity shearing resistance
        k_piston              = 3000, -- IMEP piston velocity scaler
        k_reg                 = 0.0050, -- Constant-speed governor tracking gain
        prop_direction        = 1, -- Propeller rotation direction from Engine_Database
        Init_Mom              = 220, -- [N*m] Starter cranking torque
        D_prop                = 3.20, -- [m] Propeller disc tip-to-tip diameter
        MOI_prop              = 36.0, -- [kg*m^2] Propeller polar mass moment of inertia
        prop_pitch_min        = 21.0, -- [deg] Fine pitch limit for takeoff
        prop_pitch_max        = 55.0, -- [deg] Coarse pitch limit for dive/cruise
        prop_pitch_feather    = 85.0, -- [deg] Feathered streamlined pitch angle
        prop_blades_count     = 3, -- Propeller blade count

    }, -- end of engine
}, -- end of SFM_Data

Damage = verbose_to_dmg_properties({
    -- =========================================================================
    -- 1. NOSE & ENGINE COMPARTMENT
    -- =========================================================================
    ["FUSELAGE_BOTTOM"] = {
        critical_damage = 5.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 2.5, skin = "Aluminum", thickness = 0.0012, spar = "Truss"},
    },
    ["NOSE_LEFT_SIDE"] = {
        critical_damage = 4.0,
        children = {"ENGINE"},
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 2.0, skin = "Aluminum", thickness = 0.0010},
        innards = {
            -- 2 x Type 97 7.7 mm sincronizadas (morro izquierdo)
            { id = "XGun-100",     skin = "Steel",    wall = 0.004 },
            { id = "XAmmoBox-100", skin = "Aluminum", wall = 0.002 },
        },
    },
    ["NOSE_RIGHT_SIDE"] = {
        critical_damage = 4.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 2.0, skin = "Aluminum", thickness = 0.0010},
        innards = {
            { id = "XGun-101",     skin = "Steel",    wall = 0.004 },
            { id = "XAmmoBox-101", skin = "Aluminum", wall = 0.002 },
        },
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
            -- Chin coolant / oil radiator
            { id = "XEng0OilRadiator0", skin = "Steel", wall = 0.003 },
            -- 10: Crankcase & inverted V-12 block (liquid-cooled)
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
            -- Sin blindaje historico real: placas finas para casar con el EDM
            { id = "XArmor00",        skin = "Steel", wall = 0.005 },  -- respaldo del piloto
            { id = "XArmor01",        skin = "Glass", wall = 0.006 },  -- parabrisas (no blindado)
            { id = "XCtrlCrew0Stick", skin = "Steel", wall = 0.003, plenum = 0.001 },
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
        children = {"FUSELAGE_BOTTOM", "NOSE_LEFT_SIDE", "COCKPIT", "WING_L_IN", "TAIL_LEFT_SIDE"},
        fuel_tank = {critical_damage = 2.0, volume = 280.0, integrity_loss_rate = 0.50},
        failures = {
            { "FUEL_TANK_03_MINOR_LEAK",  0.40 },
            { "FUEL_TANK_03_MEDIUM_LEAK", 0.25 },
            { "FUEL_TANK_03_MAJOR_LEAK",  0.15 },
            { "FUEL_TANK_03_FIRE",        0.20 },
            { "FUEL_TANK_03_EXPLODED",    0.05 },
        },
        innards = {
            -- Ametralladora trasera Type 92 7.7 mm del radio-artillero
            { id = "XGun-102",     skin = "Steel",    wall = 0.004 },
            { id = "XAmmoBox-102", skin = "Aluminum", wall = 0.002 },
            { id = "XArmor02",     skin = "Steel",    wall = 0.003 },  -- mamparo cortafuegos
            { id = "XArmor03",     skin = "Steel",    wall = 0.003 },
            -- Radio operator / rear gunner
            { id = "XCrew1" },
            { id = "XCrew1H" },
            -- 14: Fuselage Ventral Fuel Tank (280 L)
            { id = "XFuelTank0",         skin = "Aluminum", wall = 0.002, plenum = 0.65 },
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
            { id = "XFuelTank1", skin = "Aluminum", wall = 0.002, plenum = 0.70 },
        },
    },
    ["WING_L_CENTER"] = {
        critical_damage = 8.5,
        args = {-1},
        damage_boundary = 0.15,
        droppable = false,
        construction = {durability = 3.8, skin = "Aluminum", thickness = 0.0012, spar = "FlangeBeam"},
        children = {"WING_L_OUT"},
        innards = {
            { count = 2, durability = 1.10, id = "XSparWLHMid", plenum = 0.22, skin = "Aluminum", wall = 0.010 },
        },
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
            { id = "XFuelTank2", skin = "Aluminum", wall = 0.002, plenum = 0.70 },
        },
    },
    ["WING_R_CENTER"] = {
        critical_damage = 8.5,
        args = {-1},
        damage_boundary = 0.15,
        droppable = false,
        construction = {durability = 3.8, skin = "Aluminum", thickness = 0.0012, spar = "FlangeBeam"},
        children = {"WING_R_OUT"},
        innards = {
            { count = 2, durability = 1.10, id = "XSparWRHMid", plenum = 0.22, skin = "Aluminum", wall = 0.010 },
        },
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
        innards = {
            { count = 2, durability = 0.7, id = "XSparKeelOut", plenum = 0.14, skin = "Aluminum", wall = 0.005 },
        },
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

lights_data = {	typename = "collection", lights = {
    [1] = {typename = "collection",lights = {}},
	[2] = {typename = "collection",
			lights = {-- Landing light
					  {typename = "spotlight",
					   connector = "MAIN_SPOT_PTR_02",
					   argument = 209,
					   dir_correction = {elevation = math.rad(-1)}
					  },
					  {-- Landing/Taxi light
					   typename = "spotlight",
					   connector = "MAIN_SPOT_PTR_01",
					   argument = 208,
					   dir_correction = {elevation = math.rad(3)}
					  }
					 }
			},
    [3]	= {typename = "collection",
			lights = {-- Left Position Light (red)
					  {typename = "omnilight",
					   connector = "BANO_1",
					   color = {0.99, 0.11, 0.3},
					   pos_correction  = {0, 0, -0.2},
					   argument  = 190
					  },
					  -- Right Position Light (green)
					  {typename = "omnilight",
					   connector = "BANO_2",
					   color = {0, 0.894, 0.6},
					   pos_correction = {0, 0, 0.2},
					   argument  = 191
					   },
					  -- Tail Position Light (white)
					  {typename = "omnilight",
					  connector = "BANO_0",
					  color = {1, 1, 1},
					  pos_correction  = {0, 0, 0},
					  argument  = 192
					  }}
			},
    [4] = {typename = "collection",lights = {}},
	[5]	= {typename = "collection",lights = {}},
	}}, -- end lights_data
}

add_aircraft(yokosukad4y2)
