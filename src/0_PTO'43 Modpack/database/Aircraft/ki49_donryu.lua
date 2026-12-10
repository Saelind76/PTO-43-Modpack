-- [PTO'43] Modpack: Shapes, Liveries and Textures are mounted by entry.lua

--[[
============================================================================================================
MOD: Nakajima Ki-49-II Donryu "Helen"              [PTO'43] Modpack
AIRCRAFT TYPE: Imperial Japanese Army Air Force (IJAAF) Twin-Engine Heavy Bomber
POWERPLANT: 2x Nakajima Ha-109 14-Cylinder Air-Cooled Radial Engines (1,500 HP each)

Model built in Blender; EDM exported with 3 LODs (105,569 / 32,078 / 11,603 tris).
Collision shell and X-Ray follow the G4M2 Betty naming, so the Betty damage table is reused.
============================================================================================================
]]

local turret_ammo_20mm = { "20mm_HE", "20mm_AP" }
local turret_ammo_77   = { "762_B_T", "762_B_AP" }

local function TurretMount(turret_name, tbl, turret_)
    tbl.category = CAT_GUN_MOUNT
    tbl.name     = turret_name

    tbl.supply = {
        shells = tbl.supply and tbl.supply.shells or turret_ammo_77,
        mixes  = tbl.supply and tbl.supply.mixes or {{1, 2, 1, 2}},
        count  = tbl.supply and tbl.supply.count or 800,
    }
    if tbl.mixes then tbl.supply.mixes = tbl.mixes; tbl.mixes = nil end
    if tbl.count then tbl.supply.count = tbl.count; tbl.count = nil end

    tbl.gun = tbl.gun or {}
    tbl.gun.max_burst_length      = tbl.gun.max_burst_length or 40
    tbl.gun.rates                 = tbl.gun.rates or {900}
    tbl.gun.recoil_coeff          = tbl.gun.recoil_coeff or 0.8
    tbl.gun.barrel_circular_error = tbl.gun.barrel_circular_error or 0.005
    tbl.gun.barrels_count         = tbl.gun.barrels_count or 1
    tbl.gun.trigger               = tbl.gun.trigger or {name = "GunTrigger"}

    tbl.effective_fire_distance = tbl.effective_fire_distance or 800
    tbl.drop_cartridge          = 204
    tbl.ejector_pos             = tbl.ejector_pos or {0.0, 0.05, 0.0}
    tbl.ejector_dir             = tbl.ejector_dir or {0.0, -1.0, 0.0}
    tbl.supply_position         = tbl.supply_position or {0.0, 0.30, -0.30}
    tbl.aft_gun_mount           = (tbl.aft_gun_mount ~= nil) and tbl.aft_gun_mount or false
    tbl.muzzle_pos              = tbl.muzzle_pos or {0, 0, 0}
    tbl.azimuth_initial         = tbl.azimuth_initial or 0.0
    tbl.elevation_initial       = tbl.elevation_initial or 0.0
    tbl.turret                  = turret_
    tbl.effect_arg_number       = tbl.effect_arg_number or 432

    tbl.effects = tbl.effects or {
        {name = "FireEffect", arg = tbl.effect_arg_number or 432, attenuation = 2.0, light_pos = {0.5, 0.5, 0.0}, light_time = 0.1},
        {name = "SmokeEffect"},
    }
    return declare_weapon(tbl)
end

-- =============================================================================
-- AIRCRAFT CORE DEFINITION: NAKAJIMA Ki-49-II DONRYU
-- =============================================================================
ki49_donryu = {
    Name                = 'ki49_donryu',
    DisplayName         = _('[PTO43] Nakajima Ki-49-II "Donryu"'),
    Picture             = current_mod_path..'/Textures/ImagesGUI/ki49_donryu.png',
    Rate                = 30,
    Shape               = "ki49",
    XRayShape           = "ki49_X-Ray",

    propellorShapeType  = "3ARG_PROC_BLUR",
    propellorShapeName  = "ki49_blade.FBX",
    propellorShapeBlurX = 1.0,
    prop_blades_count   = 3,
    prop_locations      = {
        {3.20,  0.26, -2.47}, {0.0, 0.0, 0.0},
        {3.20,  0.26,  2.47}, {0.0, 0.0, 0.0},
    },

    shape_table_data = {
        {
            file     = 'ki49',
            life     = 26,
            vis      = 3,
            fire     = {300, 2},
            username = 'ki49_donryu',
            index    = WSTYPE_PLACEHOLDER,
        },
    },

    mapclasskey = "P0091000027",
    attribute   = {wsType_Air, wsType_Airplane, wsType_Intruder, WSTYPE_PLACEHOLDER, "Strategic bombers"},
    Categories  = {},

    LandRWCategories    = { [1] = { Name = "Runway" } },
    TakeOffRWCategories = { [1] = { Name = "Runway" } },

    -- =========================================================================
    -- 1. DIMENSIONS, MASS & AIRSPEEDS  (ficha Ki-49-II; envergadura y largo medidos del modelo)
    -- =========================================================================
    M_empty    = 6070,
    M_nominal  = 10680,
    M_max      = 11400,
    M_fuel_max = 1900,

    wing_area       = 69.05,
    wing_span       = 20.42,   -- medido: +-10.21 en el modelo
    wing_type       = 0,
    wing_root_chord = 4.05,
    wing_tip_chord  = 1.80,
    wing_sweep      = 3.0,
    length          = 16.50,   -- medido: morro 5.80 a cola -10.71
    height          = 4.25,

    V_max_sea_level = 106.0,   -- ~382 km/h
    V_max_h         = 136.7,   -- ~492 km/h a 5000 m
    V_max_altitude  = 136.7,
    V_opt           = 97.2,    -- ~350 km/h crucero
    V_take_off      = 42.0,
    V_land          = 36.5,
    Vy_max          = 8.0,
    H_max           = 9300,
    Mach_max        = 0.65,

    thrust_sum_max           = 3100,
    thrust_sum_ab            = 3100,
    average_fuel_consumption = 0.053,
    CAS_min                  = 35.0,
    Ny_min                   = -2.0,
    Ny_max                   = 4.5,
    Ny_max_e                 = 5.0,
    AOA_take_off             = 0.14,
    bank_angle_max           = 30,
    flaps_maneuver           = 0.3,
    range                    = 2950,
    RCS                      = 17.0,
    IR_emission_coeff        = 0.15,
    IR_emission_coeff_ab     = 0,
    has_afteburner              = false,
    has_speedbrake              = false,
    has_differential_stabilizer = false,
    tand_gear_max             = 0.577,
    tanker_type               = 0,
    is_tanker                 = false,
    brakeshute_name           = 0,
    air_refuel_receptacle_pos = {0, 0, 0},
    aim_error_dive_bombing  = 1.5,
    aim_error_ground_attack = 1.0,
    aim_error_level_bombing = 2.0,

    -- Tren: contacto de neumatico medido en Blender (frame 200, tren abajo; sin animacion de amortiguador)
    main_gear_pos                            = { 0.55, -1.915,  2.47}, -- contacto neumatico (eje -1.380 - r 0.535)
    main_gear_amortizer_direct_stroke        = 0.0,
    main_gear_amortizer_reversal_stroke      = 0.0,
    main_gear_amortizer_normal_weight_stroke = 0.0,
    nose_gear_pos                            = {-9.03, -1.015,  0.000}, -- contacto rueda de cola (arg 0; eje -0.830 - r 0.185)
    nose_gear_amortizer_direct_stroke        = 0.0,
    nose_gear_amortizer_reversal_stroke      = 0.0,
    nose_gear_amortizer_normal_weight_stroke = 0.0,
    wing_tip_pos                             = {-0.40, -0.50, 10.21},
    nose_gear_wheel_diameter                 = 0.370, -- medido en el modelo
    main_gear_wheel_diameter                 = 1.070, -- medido en el modelo

    engines_count = 2,

    -- =========================================================================
    -- 2. ESCAPES (2x Nakajima Ha-109)
    -- =========================================================================
    engines_nozzles = {
        [1] = { pos = {1.30, -0.25, -2.75}, elevation = math.rad(-5.0), azimuth = math.rad(-15.0),
                diameter = 0.12, exhaust_length_ab = 0.0, exhaust_length_ab_K = 0.0, smokiness_level = 0.040, engine_number = 1 },
        [2] = { pos = {1.30, -0.25, -2.20}, elevation = math.rad(-5.0), azimuth = math.rad( 15.0),
                diameter = 0.12, exhaust_length_ab = 0.0, exhaust_length_ab_K = 0.0, smokiness_level = 0.040, engine_number = 1 },
        [3] = { pos = {1.30, -0.25,  2.20}, elevation = math.rad(-5.0), azimuth = math.rad(-15.0),
                diameter = 0.12, exhaust_length_ab = 0.0, exhaust_length_ab_K = 0.0, smokiness_level = 0.040, engine_number = 2 },
        [4] = { pos = {1.30, -0.25,  2.75}, elevation = math.rad(-5.0), azimuth = math.rad( 15.0),
                diameter = 0.12, exhaust_length_ab = 0.0, exhaust_length_ab_K = 0.0, smokiness_level = 0.040, engine_number = 2 },
    },

    -- =========================================================================
    -- 3. TRIPULACION (Ki-49: 8 hombres)
    -- =========================================================================
    crew_size = 8,
    crew_members = {
        [1] = { pilot_name = "pilot_bf109", ejection_seat_name = 0, drop_canopy_name = 0, pos = { 2.60,  0.80, -0.35}, role = "pilot",          role_display_name = _("Pilot") },
        [2] = { pilot_name = "pilot_bf109", ejection_seat_name = 0, drop_canopy_name = 0, pos = { 2.60,  0.80,  0.35}, role = "copilot",        role_display_name = _("Co-Pilot") },
        [3] = { pilot_name = "pilot_bf109", ejection_seat_name = 0, drop_canopy_name = 0, pos = { 5.30,  0.00,  0.00}, role = "navigator",      role_display_name = _("Bombardier / Nose Gunner") },
        [4] = { pilot_name = "pilot_bf109", ejection_seat_name = 0, drop_canopy_name = 0, pos = { 1.00,  0.40,  0.00}, role = "flight_officer", role_display_name = _("Navigator / Radio Operator") },
        [5] = { pilot_name = "pilot_bf109", ejection_seat_name = 0, drop_canopy_name = 0, pos = {-4.55,  1.10,  0.00}, role = "gunner",         role_display_name = _("Dorsal 20mm Gunner") },
        [6] = { pilot_name = "pilot_bf109", ejection_seat_name = 0, drop_canopy_name = 0, pos = {-6.20,  0.10, -0.70}, role = "gunner",         role_display_name = _("Left Waist Gunner") },
        [7] = { pilot_name = "pilot_bf109", ejection_seat_name = 0, drop_canopy_name = 0, pos = {-6.20,  0.10,  0.70}, role = "gunner",         role_display_name = _("Right Waist Gunner") },
        [8] = { pilot_name = "pilot_bf109", ejection_seat_name = 0, drop_canopy_name = 0, pos = {-10.30, 0.16,  0.00}, role = "gunner",         role_display_name = _("Tail Gunner") },
    },

    -- =========================================================================
    -- 4. FUEGOS
    -- =========================================================================
    fires_pos = {
        [1]  = { 2.20, -0.10, -2.47},
        [2]  = { 2.20, -0.10,  2.47},
        [3]  = { 0.00, -0.73,  0.00},
        [4]  = {-0.20, -0.20, -1.60},
        [5]  = {-0.20, -0.20,  1.60},
        [6]  = {-0.55, -0.10, -4.20},
        [7]  = {-0.55, -0.10,  4.20},
        [8]  = {-9.20,  0.30,  0.00},
        [9]  = {-9.36,  0.56,  1.50},
        [10] = {-9.36,  0.56, -1.50},
        [11] = {-2.00,  0.90,  0.00},
    },

    detection_range_max  = 0,
    radar_can_see_ground = false,
    CanopyGeometry = { azimuth = {-180.0, 180.0}, elevation = {-50.0, 90.0} },
    Sensors = {},

    HumanRadio = { frequency = 124.0, editable = true, minFrequency = 100.000, maxFrequency = 156.000, modulation = MODULATION_AM },

    SingleChargeTotal   = 0,
    CMDS_Incrementation = 0,
    ChaffDefault        = 0,
    ChaffChargeSize     = 0,
    FlareDefault        = 0,
    FlareChargeSize     = 0,
    CMDS_Edit           = false,

    -- =========================================================================
    -- 5. ARTILLERIA DEFENSIVA  (args del rig: 450/451 dorsal, 452/453 morro, 454/455 cola)
    -- =========================================================================
    Guns = {
        TurretMount("DorsalTurret",
            { muzzle_pos = {-4.55, 1.50, 0.00}, aft_gun_mount = false,
              supply = { shells = turret_ammo_20mm, mixes = {{1, 2}}, count = 450 },
              effective_fire_distance = 1000,
              gun = { max_burst_length = 30, rates = {850} },
            },
            { name = "DorsalTurret", H_Arg = 450, V_Arg = 451,
              H_Min = -90.0, H_Max = 90.0, V_Min = -5.0, V_Max = 45.0,
              H_Vel = 45.0, V_Vel = 45.0, crewMemberInCommandIdx = 5 }
        ),
        TurretMount("NoseTurret",
            { muzzle_pos = {6.22, 0.00, 0.00}, aft_gun_mount = false,
              effective_fire_distance = 800,
              gun = { max_burst_length = 40, rates = {900} },
            },
            { name = "NoseTurret", H_Arg = 452, V_Arg = 453,
              H_Min = -35.0, H_Max = 35.0, V_Min = -25.0, V_Max = 45.0,
              H_Vel = 45.0, V_Vel = 45.0, crewMemberInCommandIdx = 3 }
        ),
        TurretMount("TailTurret",
            { muzzle_pos = {-11.15, 0.16, 0.00}, aft_gun_mount = true,
              azimuth_initial = math.rad(180.0),
              effective_fire_distance = 800,
              gun = { max_burst_length = 40, rates = {900} },
            },
            { name = "TailTurret", H_Arg = 454, V_Arg = 455,
              H_Min = -40.0, H_Max = 40.0, V_Min = -25.0, V_Max = 45.0,
              H_Vel = 45.0, V_Vel = 45.0, crewMemberInCommandIdx = 8 }
        ),
    },

    -- =========================================================================
    -- 6. BODEGA DE BOMBAS (compuertas = arg 26; 1000 kg maximo)
    -- =========================================================================
    Pylons = {
        pylon(1, 0, 0.90, -0.80, 0.00, {use_full_connector_position = false, arg = 26},
        {
            { CLSID = "PTO_JP_TYPE98_250KG",    arg_value = 1.0 },
            { CLSID = "PTO_JP_TYPE97_60KG",     arg_value = 1.0 },
            { CLSID = "SC_50",                  arg_value = 1.0 },
            { CLSID = "SC_250",                 arg_value = 1.0 },
            { CLSID = "{AN-M64}",               arg_value = 1.0 },
        }),
        pylon(2, 0, -0.90, -0.80, 0.00, {use_full_connector_position = false, arg = 26},
        {
            { CLSID = "PTO_JP_TYPE98_250KG",    arg_value = 1.0 },
            { CLSID = "PTO_JP_TYPE2_500KG",     arg_value = 1.0 },
            { CLSID = "SC_250",                 arg_value = 1.0 },
            { CLSID = "SC_500",                 arg_value = 1.0 },
            { CLSID = "{AN-M64}",               arg_value = 1.0 },
        }),
    },

    Tasks = {
        aircraft_task(GroundAttack),
        aircraft_task(CAS),
        aircraft_task(RunwayAttack),
        aircraft_task(AntishipStrike),
        aircraft_task(AFAC),
    },
    DefaultTask = aircraft_task(GroundAttack),

SFM_Data = {
    aerodynamics = {
        -- Control authority & stability derivatives (DCS convention)
        Cy0         = 0.1968, -- Zero-AoA 3D Wing Lift Coefficient (Rigorous Formulation)
        Mzalfa      = 6.8000, -- Pitch moment stability derivative (positive in DCS)
        Mzalfadt    = 0.825, -- Pitch rate damping factor (positive in DCS)
        kjx         = 1.4330, -- Roll inertia factor
        kjz         = 0.0011, -- Yaw directional stability factor
        Czbe        = -0.0128, -- Directional weathercock side force derivative

        -- Drag & high-lift coefficients
        cx_gear     = 0.0224, -- Landing gear parasite drag increment
        cx_flap     = 0.0497, -- Landing flaps parasite drag increment
        cy_flap     = 0.4317, -- Landing flaps maximum lift increment
        cx_brk      = 0.07019, -- Airbrake / dive flap parasite drag increment

        table_data = {
            --      M     Cx0      Cya      B       B4     Omxmax  Aldop  Cymax
            [1]  = {0.00, 0.03168, 0.075, 0.06407, 0.41053, 0.026, 9.68, 0.913}, -- Static / Taxi
            [2]  = {0.08, 0.03168, 0.075, 0.06448, 0.28737, 0.179, 11.85, 1.071}, --Clean Stall Speed (Vs) / Deep Dogfight
            [3]  = {0.15, 0.03093, 0.076, 0.06554, 0.24550, 0.384, 13.18, 1.168}, -- Zoom Climb Threshold / Final Approach
            [4]  = {0.24, 0.03006, 0.077, 0.06798, 0.14369, 0.563, 13.81, 1.217}, -- Corner Speed / Optimal Sustained Turn
            [5]  = {0.34, 0.02929, 0.078, 0.07244, 0.10674, 0.640, 13.88, 1.192}, -- High Energy Combat / Peak Roll Rate
            [6]  = {0.44, 0.02880, 0.078, 0.07945, 0.08211, 0.550, 12.62, 1.034}, -- Max Level Speed (Vmax) / Fast Cruise
            [7]  = {0.55, 0.02880, 0.078, 0.09185, 0.16421, 0.259, 9.50, 0.791}, -- Dive Entry (Vne) / Heavy Control Stiffening
            [8]  = {0.65, 0.02880, 0.078, 0.11094, 0.41053, 0.144, 6.85, 0.584}, -- Wave Drag Onset (M_CR) / Roll Lockout
            [9]  = {0.75, 0.02880, 0.062, 0.14644, 1.64213, 0.077, 5.67, 0.389}, -- Transonic Drag Divergence (M_DD)
            [10] = {0.85, 0.02880, 0.041, 0.23087, 6.56851, 0.029, 4.65, 0.219}, -- Terminal Structural Shock / Safety Limit
        }, -- end of table_data
    }, -- end of aerodynamics

    -- --------------------------------------------------------------------------------------------------------
    --  PISTON ENGINE & SUPERCHARGER SPECIFICATION (SFM_Data.engine, typeng = 2)
    -- --------------------------------------------------------------------------------------------------------
    engine = {
        Nominal_RPM           = 2700.0, -- 2026-12-06: rpm nominales del Ha-109 (antes 2450)
        Nmg                   = 23.0, -- [%] Idle RPM Percentage
        MinRUD                = 0, -- Minimum throttle state
        MaxRUD                = 1, -- Maximum throttle state
        MaksRUD               = 1.00, -- 100% Military Dry Power Position
        ForsRUD               = 1.00, -- Emergency War Power (WEP) Position
        typeng                = 2, -- [enum] 2 = Piston engine with propeller dynamics
        type                  = "Piston", -- Engine Architecture ******************************
        Startup_Prework       = 12, -- Cranking duration before ignition
        Startup_RPMs          = { {0, 0}, {1, 66}, {4.6, 66}, {5, 300}, {5.5, 450}, {7, 500}, {9, 800}, {12, 900} },
        Startup_Ignition_Time = 7, -- Seconds to cylinder firing catch
        Shutdown_Duration     = 6.8, -- Spindown duration in seconds
        cylinder_firing_order = {1, 10, 5, 14, 9, 4, 13, 8, 3, 12, 7, 2, 11, 6},

        -- Mechanical & Thermodynamic Engine Dimensions
        Displ                 = 37.7, -- 2026-12-06: [L] Ha-109 (antes 42.10, que es el Ha-101 de la Sally)
        Stroke                = 0.16, -- 2026-12-06: [m]
        V_pist_0              = 13.88, -- [m/s] Mean linear piston velocity at nominal METO RPM
        k_Eps                 = 6.7, -- 2026-12-06: relacion de compresion del Ha-109
        k_gearbox             = 1.562, -- 2026-12-06: reductora del Ha-109; con 2700 rpm deja la pala de 3,40 m a 308 m/s de punta

        -- Supercharger & Intake Manifold Pressure Regulation
        hMaxEng               = 5.2, -- 2026-12-06: [km] altitud critica del Ha-109 (antes 4.4)
        k_boost               = 1.45, -- 2026-12-06: Ha-109 (antes 1.38)
        k_cfug                = 0.0015, -- Centrifugal compressor pressure rise factor
        k_vel                 = 0.013, -- Intake ram air recovery factor
        k_adiab_1             = 0.0379, -- Supercharger Stage 1 charge heating coefficient
        k_adiab_2             = 0.0379, -- Supercharger Stage 2 charge heating coefficient
        k_after_cool          = 0.350, -- Engine intercooling booster efficiency
        MAX_Manifold_P_1      = 133300, -- [Pa] Max continuous/METO manifold pressure
        MAX_Manifold_P_2      = 153300, -- [Pa] Military dry takeoff manifold pressure
        MAX_Manifold_P_3      = 153300, -- [Pa] WEP wet emergency manifold pressure

        -- Deactivation of Linear Power Derivatives (Dynamic Simulation Enforcement)
        dpdh_m                = 1800, -- [Pa/m] 
        dpdh_f                = 1800, -- [Pa/m] 
        cemax                 = 0.37, -- [kg/s] Fuel consumption parameter
        cefor                 = 0.37, -- [kg/s] WEP fuel consumption parameter

        -- Thrust Table (Mach vs Available Thrust Pmax/Pfor in Newtons)
        table_data = {
            --      M     Pmax (N)   
            [1]  = {0.00, 12738.9}, -- Static Takeoff Thrust
            [2]  = {0.08, 12113.4}, -- Takeoff Roll (~70 kts)
            [3]  = {0.15, 11465.0}, -- Climb Accel (~140 kts)
            [4]  = {0.24, 10675.2}, -- Combat Climb (~210 kts)
            [5]  = {0.34, 9872.7}, -- Fast Cruise (~280 kts)
            [6]  = {0.44, 9082.8}, -- Near Vne (~350 kts)
            [7]  = {0.55, 8382.2}, -- High Speed Dive
            [8]  = {0.65, 7910.9}, -- Dive Compressibility
            [9]  = {0.75, 7605.1}, -- Transonic Buffeting
            [10] = {0.85, 6025.5}, -- Propeller Windmilling Limit
        }, -- end of engine table_data

        -- Cooling, Friction & Governor Dynamics
        dcx_eng               = 0.022, -- 2026-12-06: Ha-109
        Nu_0                  = 1.20, -- Propeller static thrust coefficient at V=0
        Nu_1                  = 0.88, -- 2026-12-06: Ha-109
        Nu_2                  = 0.0010, -- Helical tip Mach shock loss coefficient
        N_indic_0             = 1100000, -- 2026-12-06: [W] Ha-109 de la hoja v2.7, por motor
        N_fr_0                = 0.0774, -- 2026-12-06: v2.6: ED friction x N_indic_0/1023040
        N_fr_1                = 0.0215, -- 2026-12-06: v2.6: ED friction x N_indic_0/1023040
        P_oil                 = 495438, -- [Pa] Engine oil operating pressure
        k_oil                 = 0.00004, -- Oil viscosity shearing resistance
        k_piston              = 3000, -- IMEP piston velocity scaler
        k_reg                 = 0.0050, -- Constant-speed governor tracking gain
        prop_direction        = 1, -- +1 for CCW from front / CW from cockpit view
        Init_Mom              = 220, -- [N*m] Starter cranking torque
        D_prop                = 3.40, -- [m] Propeller disc tip-to-tip diameter
        MOI_prop              = 46.0, -- [kg*m^2] Propeller polar mass moment of inertia
        prop_pitch_min        = 18.0, -- [deg] Fine pitch limit for takeoff
        prop_pitch_max        = 50.0, -- [deg] Coarse pitch limit for dive/cruise
        prop_pitch_feather    = 85.0, -- [deg] Feathered streamlined pitch angle
        prop_blades_count     = 3, -- Propeller blade count

    }, -- end of engine
}, -- end of SFM_Data



	-- =========================================================================
    -- 8. DAMAGE MODEL (Ki-49-II DONRYU) -- tabla de la G4M2, 41 zonas, nombres identicos
    -- Las 41 zonas coinciden una a una con ki49_collision.edm
    -- =========================================================================
    Damage = verbose_to_dmg_properties({
        -- =====================================================================
        -- 1. NOSE & FORWARD COMPARTMENTS (BOMBARDIER / BOW GUNNER)
        -- =====================================================================
        ["NOSE_BOTTOM"] = {
            critical_damage = 7.0,
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 2.2, skin = "Aluminum", thickness = 0.0010, spar = "Truss"},
            children = {"NOSE_LEFT_SIDE", "NOSE_RIGHT_SIDE"},
            innards = {
                { id = "XCrew1" },  -- Nose bombardier / bow gunner torso
                { id = "XCrew1H" }, -- Nose bombardier / bow gunner head
            },
        },
        ["NOSE_LEFT_SIDE"] = {
            critical_damage = 6.0,
            --  args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 2.0, skin = "Aluminum", thickness = 0.0010},
        },
        ["NOSE_RIGHT_SIDE"] = {
            critical_damage = 6.0,
            --  args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 2.0, skin = "Aluminum", thickness = 0.0010},
        },

        -- =====================================================================
        -- 2. FLIGHT DECK, FUSELAGE STATIONS & DORSAL TURRET
        -- =====================================================================
        ["COCKPIT"] = {
            critical_damage = 5.5,
            --  args = {-1},
            damage_boundary = 0.25,
            droppable = false,
            construction = {durability = 2.0, skin = "Glass", thickness = 0.0035, spar = "Truss"},
            innards = {
                { id = "XCrew0" },          -- Command pilot torso
                { id = "XCrew0H" },         -- Command pilot head
                { id = "XCtrlCrew0Stick", skin = "Steel", wall = 0.025 },
            },
        },
		["CABIN_LEFT_SIDE"] = {
            critical_damage = 12.0,
            --  args = {-1},
            damage_boundary = 0.25,
            droppable = false,
            construction = {durability = 2.5, skin = "Aluminum", thickness = 0.0012, spar = "Truss"},
            children = {"COCKPIT", "NOSE_BOTTOM", "WING_L_IN", "FUSELAGE_TOP"}, 
            innards = {
                { id = "XCtrlLineElevator", skin = "Steel", wall = 0.002, plenum = 0.001 },
                { id = "XCtrlLineRudder",   skin = "Steel", wall = 0.002, plenum = 0.001 },
            },
        },
        ["CABIN_RIGHT_SIDE"] = {
            critical_damage = 12.0,
            --  args = {-1},
            damage_boundary = 0.25,
            droppable = false,
            construction = {durability = 2.5, skin = "Aluminum", thickness = 0.0012, spar = "Truss"},
            children = {"WING_R_IN"},
        },
        ["FUSELAGE_BOTTOM"] = {
            critical_damage = 16.0,
            --  args = {-1},
            damage_boundary = 0.25,
            droppable = false,
            construction = {durability = 2.8, skin = "Aluminum", thickness = 0.0014, spar = "Truss"},
            children = {"CABIN_LEFT_SIDE", "CABIN_RIGHT_SIDE", "TAIL_LEFT_SIDE", "TAIL_RIGHT_SIDE"},
            -- Unprotected ventral keel fuel cell (640 L): high ignition probability
            fuel_tank = {critical_damage = 2.5, volume = 640.0, integrity_loss_rate = 0.60},
            failures = {
                { "FUEL_TANK_00_MINOR_LEAK",  0.50 },
                { "FUEL_TANK_00_MEDIUM_LEAK", 0.35 },
                { "FUEL_TANK_00_MAJOR_LEAK",  0.25 },
                { "FUEL_TANK_00_FIRE",        0.35 },
                { "FUEL_TANK_00_EXPLODED",    0.10 },
            },
            innards = {
                { id = "XFuelTank0", skin = "Aluminum", wall = 0.002, plenum = 0.65 },
            },
        },
		["FUSELAGE_TOP"] = { 
            critical_damage = 4.5,
            --  args = {-1},
            damage_boundary = 0.25,
            droppable = false,
            construction = {durability = 1.8, skin = "Glass", thickness = 0.0040, spar = "Truss"},
            innards = {
                { id = "XCrew2" },  -- Artillero dorsal 20mm
                { id = "XCrew2H" },
            },
		},
        -- =====================================================================
        -- 3. PORT POWERPLANT & NACELLE (MITSUBISHI KASEI 25 #0, Z = -2.98m)
        -- =====================================================================
        ["ENGINE_L"] = {
            critical_damage = 8.5,
            --  args = {-1},
            damage_boundary = 0.10,
            droppable = false,
            refractory = true,
            construction = {durability = 3.5, skin = "CastIron", thickness = 0.0080, spar = "Rod"},
            children = {"ROTOR_L"},
            failures = {
                { "ENG0_OIL_RADIATOR_0_PIERCED", 0.60 },
                { "ENG0_OIL_HOSE_0_LEAK",        0.40 },
                { "ENG0_JAMMED",                 0.15 },
            },
            innards = {
                { id = "XEng0Case",         skin = "CastIron", wall = 0.020 },
                { id = "XEng0OilTank0",     skin = "Aluminum", wall = 0.004 },
                { id = "XEng0Supercharger", skin = "Steel",    wall = 0.006 },
            },
        },
        ["ROTOR_L"] = {
            critical_damage = 3.0,
            --  args = {-1},
            droppable = true,
            construction = {durability = 1.8, skin = "Steel", thickness = 0.0040, spar = "Rod"},
        },
        ["MTG_L"] = {
            critical_damage = 8.0,
            --  args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 2.2, skin = "Aluminum", thickness = 0.0012},
            children = {"ENGINE_L", "MTG_L_BOTTOM"},
        },
        ["MTG_L_BOTTOM"] = {
            critical_damage = 7.5,
            --  args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 2.2, skin = "Aluminum", thickness = 0.0012},
            children = {"WHEEL_L"},
            radiator = {critical_damage = 1.2, volume = 0.35},
            innards = {
                { id = "XEng0OilRadiator0", skin = "Steel", wall = 0.003 },
            },
        },

        -- =====================================================================
        -- 4. STARBOARD POWERPLANT & NACELLE (MITSUBISHI KASEI 25 #1, Z = +2.98m)
        -- =====================================================================
        ["ENGINE_R"] = {
            critical_damage = 8.5,
            --  args = {-1},
            damage_boundary = 0.10,
            droppable = false,
            refractory = true,
            construction = {durability = 3.5, skin = "CastIron", thickness = 0.0080, spar = "Rod"},
            children = {"ROTOR_R"},
            failures = {
                { "ENG1_OIL_RADIATOR_0_PIERCED", 0.60 },
                { "ENG1_OIL_HOSE_0_LEAK",        0.40 },
                { "ENG1_JAMMED",                 0.15 },
            },
            innards = {
                { id = "XEng1Case",         skin = "CastIron", wall = 0.020 },
                { id = "XEng1OilTank0",     skin = "Aluminum", wall = 0.004 },
                { id = "XEng1Supercharger", skin = "Steel",    wall = 0.006 },
            },
        },
        ["ROTOR_R"] = {
            critical_damage = 3.0,
            --  args = {-1},
            droppable = true,
            construction = {durability = 1.8, skin = "Steel", thickness = 0.0040, spar = "Rod"},
        },
        ["MTG_R"] = {
            critical_damage = 8.0,
            --  args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 2.2, skin = "Aluminum", thickness = 0.0012},
            children = {"ENGINE_R", "MTG_R_BOTTOM"},
        },
        ["MTG_R_BOTTOM"] = {
            critical_damage = 7.5,
            --  args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 2.2, skin = "Aluminum", thickness = 0.0012},
            children = {"WHEEL_R"},
            radiator = {critical_damage = 1.2, volume = 0.35},
            innards = {
                { id = "XEng1OilRadiator0", skin = "Steel", wall = 0.003 },
            },
        },

        -- =====================================================================
        -- 5. PORT (LEFT) WING & CONTROL SURFACES (UNARMORED INTEGRAL FUEL CELLS)
        -- =====================================================================
        ["WING_L_IN"] = {
            critical_damage = 14.0,
            --  args = {-1},
            damage_boundary = 0.15,
            droppable = true,
            construction = {durability = 3.2, skin = "Aluminum", thickness = 0.0014, spar = "FlangeBeam"},
            children = {"WING_L_CENTER", "MTG_L", "FLAP_L"},
            fuel_tank = {critical_damage = 2.5, volume = 1200.0, integrity_loss_rate = 0.60},
            failures = {
                { "FUEL_TANK_01_MINOR_LEAK",  0.50 },
                { "FUEL_TANK_01_MEDIUM_LEAK", 0.35 },
                { "FUEL_TANK_01_MAJOR_LEAK",  0.25 },
                { "FUEL_TANK_01_FIRE",        0.35 },
                { "FUEL_TANK_01_EXPLODED",    0.10 },
            },
            innards = {
                { count = 2, durability = 1.30, id = "XSparWLHIn", plenum = 0.25, skin = "Aluminum", wall = 0.012 },
                { id = "XFuelTank1", skin = "Aluminum", wall = 0.002, plenum = 0.70 },
            },
        },
        ["WING_L_CENTER"] = {
            critical_damage = 11.0,
            --  args = {-1},
            damage_boundary = 0.15,
            droppable = true,
            construction = {durability = 2.6, skin = "Aluminum", thickness = 0.0012, spar = "FlangeBeam"},
            children = {"WING_L_OUT"},
            fuel_tank = {critical_damage = 2.0, volume = 850.0, integrity_loss_rate = 0.60},
            failures = {
                { "FUEL_TANK_03_MINOR_LEAK",  0.50 },
                { "FUEL_TANK_03_MAJOR_LEAK",  0.25 },
                { "FUEL_TANK_03_FIRE",        0.35 },
            },
            innards = {
                { count = 2, durability = 1.15, id = "XSparWLHMid", plenum = 0.25, skin = "Aluminum", wall = 0.010 },
                { id = "XFuelTank3", skin = "Aluminum", wall = 0.002, plenum = 0.65 },
            },
        },
        ["WING_L_OUT"] = {
            critical_damage = 7.0,
            --  args = {-1},
            damage_boundary = 0.15,
            droppable = true,
            construction = {durability = 2.0, skin = "Aluminum", thickness = 0.0010, spar = "FlangeBeam"},
            children = {"AILERON_L"},
            innards = {
                { count = 2, durability = 0.90, id = "XSparWLHOut", plenum = 0.20, skin = "Aluminum", wall = 0.008 },
            },
        },
        ["AILERON_L"] = {
            critical_damage = 2.5,
            --  args = {-1},
            damage_boundary = 0.50,
            droppable = true,
            construction = {durability = 1.0, skin = "Fabric", thickness = 0.0006, spar = "Truss"},
        },
        ["FLAP_L"] = {
            critical_damage = 3.5,
            --  args = {-1},
            damage_boundary = 0.50,
            droppable = false,
            construction = {durability = 1.5, skin = "Aluminum", thickness = 0.0010},
        },

        -- =====================================================================
        -- 6. STARBOARD (RIGHT) WING & CONTROL SURFACES
        -- =====================================================================
        ["WING_R_IN"] = {
            critical_damage = 14.0,
            --  args = {-1},
            damage_boundary = 0.15,
            droppable = true,
            construction = {durability = 3.2, skin = "Aluminum", thickness = 0.0014, spar = "FlangeBeam"},
            children = {"WING_R_CENTER", "MTG_R", "FLAP_R"},
            fuel_tank = {critical_damage = 2.5, volume = 1200.0, integrity_loss_rate = 0.60},
            failures = {
                { "FUEL_TANK_02_MINOR_LEAK",  0.50 },
                { "FUEL_TANK_02_MEDIUM_LEAK", 0.35 },
                { "FUEL_TANK_02_MAJOR_LEAK",  0.25 },
                { "FUEL_TANK_02_FIRE",        0.35 },
                { "FUEL_TANK_02_EXPLODED",    0.10 },
            },
            innards = {
                { count = 2, durability = 1.30, id = "XSparWRHIn", plenum = 0.25, skin = "Aluminum", wall = 0.012 },
                { id = "XFuelTank2", skin = "Aluminum", wall = 0.002, plenum = 0.70 },
            },
        },
        ["WING_R_CENTER"] = {
            critical_damage = 11.0,
            --  args = {-1},
            damage_boundary = 0.15,
            droppable = true,
            construction = {durability = 2.6, skin = "Aluminum", thickness = 0.0012, spar = "FlangeBeam"},
            children = {"WING_R_OUT"},
            fuel_tank = {critical_damage = 2.0, volume = 850.0, integrity_loss_rate = 0.60},
            failures = {
                { "FUEL_TANK_04_MINOR_LEAK",  0.50 },
                { "FUEL_TANK_04_MAJOR_LEAK",  0.25 },
                { "FUEL_TANK_04_FIRE",        0.35 },
            },
            innards = {
                { count = 2, durability = 1.15, id = "XSparWRHMid", plenum = 0.25, skin = "Aluminum", wall = 0.010 },
                { id = "XFuelTank4", skin = "Aluminum", wall = 0.002, plenum = 0.65 },
            },
        },
        ["WING_R_OUT"] = {
            critical_damage = 7.0,
            --  args = {-1},
            damage_boundary = 0.15,
            droppable = true,
            construction = {durability = 2.0, skin = "Aluminum", thickness = 0.0010, spar = "FlangeBeam"},
            children = {"AILERON_R"},
            innards = {
                { count = 2, durability = 0.90, id = "XSparWRHOut", plenum = 0.20, skin = "Aluminum", wall = 0.008 },
            },
        },
        ["AILERON_R"] = {
            critical_damage = 2.5,
            --  args = {-1},
            damage_boundary = 0.50,
            droppable = true,
            construction = {durability = 1.0, skin = "Fabric", thickness = 0.0006, spar = "Truss"},
        },
        ["FLAP_R"] = {
            critical_damage = 3.5,
            --  args = {-1},
            damage_boundary = 0.50,
            droppable = false,
            construction = {durability = 1.5, skin = "Aluminum", thickness = 0.0010},
        },

        -- =====================================================================
        -- 7. TAIL SECTION, EMPENNAGE & AFT 20MM CANNON TURRET
        -- =====================================================================
        ["TAIL_LEFT_SIDE"] = {
            critical_damage = 8.0,
            --  args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 2.2, skin = "Aluminum", thickness = 0.0010},
            children = {"TAIL"},
        },
        ["TAIL_RIGHT_SIDE"] = {
            critical_damage = 8.0,
            --  args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 2.2, skin = "Aluminum", thickness = 0.0010},
        },
		["TAIL"] = {
            critical_damage = 11.0,
            --  args = {-1},
            damage_boundary = 0.20,
            droppable = true,
            construction = {durability = 2.8, skin = "Aluminum", thickness = 0.0012, spar = "FlangeBeam"},
            children = {"FIN_L_BOTTOM", "STABILIZER_L_IN", "STABILIZER_R_IN", "WHEEL_REAR"}, 
            innards = {
                { id = "XCrew3" },
                { id = "XCrew3H" },
            },
        },
        ["FIN_L_BOTTOM"] = {
            critical_damage = 7.0,
            --  args = {-1},
            damage_boundary = 0.20,
            droppable = true,
            construction = {durability = 2.0, skin = "Aluminum", thickness = 0.0010, spar = "FlangeBeam"},
            children = {"FIN_L_TOP"},
            innards = {
                { id = "XSparKeelIn", plenum = 0.25, skin = "Aluminum", wall = 0.006 },
            },
        },
        ["FIN_L_TOP"] = {
            critical_damage = 5.0,
            --  args = {-1},
            damage_boundary = 0.20,
            droppable = true,
            construction = {durability = 1.8, skin = "Aluminum", thickness = 0.0008, spar = "FlangeBeam"},
            children = {"RUDDER"},
            innards = {
                { id = "XSparKeelOut", plenum = 0.25, skin = "Aluminum", wall = 0.005 },
            },
        },
        ["RUDDER"] = {
            critical_damage = 3.5,
            --  args = {-1},
            damage_boundary = 0.50,
            droppable = true,
            construction = {durability = 1.0, skin = "Fabric", thickness = 0.0005},
        },
        ["STABILIZER_L_IN"] = {
            critical_damage = 7.0,
            --  args = {-1},
            damage_boundary = 0.20,
            droppable = true,
            construction = {durability = 2.0, skin = "Aluminum", thickness = 0.0010, spar = "FlangeBeam"},
            children = {"STABILIZER_L_OUT"},
            innards = {
                { id = "XSparStabLHIn", skin = "Aluminum", wall = 0.006 },
            },
        },
        ["STABILIZER_L_OUT"] = {
            critical_damage = 5.0,
            --  args = {-1},
            damage_boundary = 0.20,
            droppable = true,
            construction = {durability = 1.8, skin = "Aluminum", thickness = 0.0008, spar = "FlangeBeam"},
            children = {"ELEVATOR_L"},
        },
        ["ELEVATOR_L"] = {
            critical_damage = 3.0,
            --  args = {-1},
            damage_boundary = 0.50,
            droppable = true,
            construction = {durability = 1.0, skin = "Fabric", thickness = 0.0005},
        },
        ["STABILIZER_R_IN"] = {
            critical_damage = 7.0,
            --  args = {-1},
            damage_boundary = 0.20,
            droppable = true,
            construction = {durability = 2.0, skin = "Aluminum", thickness = 0.0010, spar = "FlangeBeam"},
            children = {"STABILIZER_R_OUT"},
            innards = {
                { id = "XSparStabRHIn", skin = "Aluminum", wall = 0.006 },
            },
        },
        ["STABILIZER_R_OUT"] = {
            critical_damage = 5.0,
            --  args = {-1},
            damage_boundary = 0.20,
            droppable = true,
            construction = {durability = 1.8, skin = "Aluminum", thickness = 0.0008, spar = "FlangeBeam"},
            children = {"ELEVATOR_R"},
        },
        ["ELEVATOR_R"] = {
            critical_damage = 3.0,
            --  args = {-1},
            damage_boundary = 0.50,
            droppable = true,
            construction = {durability = 1.0, skin = "Fabric", thickness = 0.0005},
        },

        -- =====================================================================
        -- 8. UNDERCARRIAGE (LANDING GEAR)
        -- =====================================================================
        ["WHEEL_L"] = {
            critical_damage = 5.0,
            --  args = {-1},
            damage_boundary = 1.0,
            droppable = false,
            refractory = true,
            construction = {durability = 2.5, skin = "Steel", thickness = 0.0050, spar = "Rod"},
        },
        ["WHEEL_R"] = {
            critical_damage = 5.0,
            --  args = {-1},
            damage_boundary = 1.0,
            droppable = false,
            refractory = true,
            construction = {durability = 2.5, skin = "Steel", thickness = 0.0050, spar = "Rod"},
        },
        ["WHEEL_REAR"] = {
            critical_damage = 3.0,
            --  args = {-1},
            damage_boundary = 1.0,
            droppable = false,
            refractory = true,
            construction = {durability = 1.8, skin = "Steel", thickness = 0.0030, spar = "Rod"},
        },
    }), 

    DamageParts = {},


    -- =========================================================================
    -- 9. LIGHTS RIGGING
    -- =========================================================================
    lights_data = {
        typename = "collection",
        lights = {
            [1] = {typename = "collection", lights = {}},
            [2] = {
                typename = "collection",
                lights = {
                    {
                        typename       = "spotlight",
                        connector      = "MAIN_SPOT_PTR_02",
                        argument       = 209,
                        dir_correction = {elevation = math.rad(-1)},
                    },
                    {
                        typename       = "spotlight",
                        connector      = "MAIN_SPOT_PTR_01",
                        argument       = 208,
                        dir_correction = {elevation = math.rad(3)},
                    },
                },
            },
            [3] = {
                typename = "collection",
                lights = {
                    {
                        typename       = "omnilight",
                        connector      = "BANO_1",
                        color          = {0.99, 0.11, 0.3},
                        pos_correction = {0, 0, -0.2},
                        argument       = 190,
                    },
                    {
                        typename       = "omnilight",
                        connector      = "BANO_2",
                        color          = {0, 0.894, 0.6},
                        pos_correction = {0, 0, 0.2},
                        argument       = 191,
                    },
                    {
                        typename       = "omnilight",
                        connector      = "BANO_0",
                        color          = {1, 1, 1},
                        pos_correction = {0, 0, 0},
                        argument       = 192,
                    },
                },
            },
            [4] = {typename = "collection", lights = {}},
            [5] = {typename = "collection", lights = {}},
        },
    },
}


add_aircraft(ki49_donryu)
