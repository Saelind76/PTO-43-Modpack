-- ============================================================================================================
-- DCS WORLD COMPLETE AIRCRAFT DEFINITION & SFM SPECIFICATION (Master Suite v2.45)
-- GENERATED FOR: AT-6D Texan
-- THEATER & PROVENANCE: Pacific Theater (PTO) | United States (USAAF / US Navy) (1943)
-- INSTALLED ENGINE POWERTRAIN: Pratt & Whitney R-1340-AN-1 Wasp
-- ARCHITECTURE: Canonical SFM Standard
-- ============================================================================================================

local _ = _ or function(str) return str end
local CAT_SHELLS    = CAT_SHELLS or 6
local CAT_GUN_MOUNT = CAT_GUN_MOUNT or 8

-- Prevent duplicate weapon declarations across [PTO'43 ModPack] aircraft
_G.PTO_Weapons_Declared = _G.PTO_Weapons_Declared or {}
local function safe_declare_weapon(tbl)
    if not tbl or not tbl.name then return end
    if _G.PTO_Weapons_Declared[tbl.name] then return tbl end
    if declare_weapon then declare_weapon(tbl) end
    _G.PTO_Weapons_Declared[tbl.name] = true
    return tbl
end

-- ============================================================================================================
-- 0. ARMAMENT DECLARATIONS (.30-06 AN/M2 Browning Shells & Gun Mounts)
-- ============================================================================================================
safe_declare_weapon({
    category             = CAT_SHELLS,
    name                 = "M2_30_06_AP",
    user_name            = _(".30-06 AP M2"),
    model_name           = "tracer_bullet_red",
    mass                 = 0.0108,
    round_mass           = 0.025,
    cartridge_mass       = 0.014,
    explosive            = 0.0,
    v0                   = 853.0,
    Dv0                  = 0.0080,
    Da0                  = 0.0007,
    Da1                  = 0.0,
    life_time            = 5.0,
    caliber              = 7.62,
    s                    = 0.0,
    j                    = 0.0,
    l                    = 0.0,
    charTime             = 0,
    cx                   = {0.7, 0.70, 0.25, 0.236, 2.31},
    k1                   = 7.0e-09,
    tracer_off           = -1,
    tracer_on            = 0.0,
    smoke_tail_life_time = 0,
    scale_tracer         = 0,
    cartridge            = 0,
})

safe_declare_weapon({
    category             = CAT_SHELLS,
    name                 = "M1_30_06_T",
    user_name            = _(".30-06 Tracer M1"),
    model_name           = "tracer_bullet_red",
    mass                 = 0.0098,
    round_mass           = 0.024,
    cartridge_mass       = 0.014,
    explosive            = 0.0,
    v0                   = 840.0,
    Dv0                  = 0.0080,
    Da0                  = 0.0007,
    Da1                  = 0.0,
    life_time            = 5.0,
    caliber              = 7.62,
    s                    = 0.0,
    j                    = 0.0,
    l                    = 0.0,
    charTime             = 0,
    cx                   = {0.7, 0.70, 0.25, 0.236, 2.31},
    k1                   = 7.0e-09,
    tracer_off           = 3.5,
    tracer_on            = 0.01,
    smoke_tail_life_time = 0.2,
    scale_tracer         = 0.9,
    cartridge            = 0,
})

local function PTO_AT6_Browning_30(tbl)
    tbl.category                = CAT_GUN_MOUNT
    tbl.name                    = tbl.name or "PTO_AT6_Browning_30"
    tbl.display_name            = _("Browning AN/M2 .30 cal")
    tbl.supply                  = tbl.supply or {
        shells = {"M2_30_06_AP", "M1_30_06_T"},
        mixes  = {{1, 1, 1, 2}},
        count  = tbl.count or 300,
    }
    tbl.gun = {
        max_burst_length = 200,
        rates            = tbl.rates or {1200},
        recoil_coeff     = 0.45,
        barrels_count    = 1,
    }
    tbl.aft_gun_mount           = false
    tbl.effective_fire_distance = 750
    tbl.drop_cartridge          = 204
    tbl.muzzle_pos              = tbl.muzzle_pos or {0.0, 0.0, 0.0}
    tbl.azimuth_initial         = tbl.azimuth_initial or 0.0
    tbl.elevation_initial       = tbl.elevation_initial or 0.0
    tbl.supply_position         = tbl.supply_position or {0.0, 0.0, 0.0}
    tbl.ejector_pos             = tbl.ejector_pos or {0.0, -0.2, 0.0}
    tbl.ejector_dir             = tbl.ejector_dir or {0.0, -1.0, 0.0}
    tbl.effects                 = tbl.effects or {
        { name = "FireEffect", arg = tbl.effect_arg_number or 350 },
        { name = "SmokeEffect" },
    }
    if declare_weapon then declare_weapon(tbl) end
    return tbl
end

-- ============================================================================================================
-- SECTION 1: IDENTITY, UI & SHAPE DEFINITIONS
-- ============================================================================================================
AT6_Texan = {
    Name                = 't6_texan',
    DisplayName         = _('[PTO43] North American AT-6D Texan'),
    Picture             = "AT6_Texan.png",
    Rate                = 30,
    Shape               = "t6_texan",
    XRayShape           = "t6_texan_XRay",
    propellorShapeType  = "3ARG_PROC_BLUR",
    propellorShapeName  = "t6_blade.FBX",
    propellorShapeBlurX = 1.0,

    shape_table_data = {
        {
            file        = 't6_texan',
            life        = 16,
            vis         = 3,
            desrt       = 'genF-oblomoki',
            fire        = {240, 2},
            username    = 't6_texan',
            index       = WSTYPE_PLACEHOLDER,
            classname   = "lLandPlane",
            positioning = "BYNORMAL",
            drawonmap   = true,
        },
        {
            name = "genF-oblomoki",
            file = "genF-oblomoki",
            fire = {240, 2},
        },
    },

    mapclasskey = "P0091000027",
    attribute   = {wsType_Air, wsType_Airplane, wsType_Battleplane, WSTYPE_PLACEHOLDER, "Battleplanes"},
    Categories  = {"{78EFB7A2-FD52-4b57-A6A6-3BF0E1D6555F}", "GroundAttack"},

    ViewSettings = {
        Cockpit = {
            [1] = {
                CockpitLocalPoint      = {1.22, 0.92, 0.00},
                CameraViewAngleLimits  = {20.000000, 120.000000},
                CameraAngleRestriction = {false, 60.000000, 0.400000},
                CameraAngleLimits      = {140.000000, -75.000000, 90.000000},
                EyePoint               = {0.000000, 0.000000, 0.000000},
                limits_6DOF            = {x = {-0.050000, 0.450000}, y = {-0.200000, 0.200000}, z = {-0.220000, 0.220000}, roll = 90.000000},
            },
        },
        Chase = {
            LocalPoint    = {4.259000, 3.819000, 0.000000},
            AnglesDefault = {180.000000, -8.000000},
        },
        Arcade = {
            LocalPoint    = {-12.041000, 6.419000, 0.000000},
            AnglesDefault = {0.000000, -8.000000},
        },
    },

    -- --------------------------------------------------------------------------------------------------------
    -- 1. PRIMARY GENERAL & AI PARAMETERS (DCS Core Aircraft Attributes — Master Suite v2.45)
    -- --------------------------------------------------------------------------------------------------------
    M_empty                 = 1886, -- [kg] Operational empty weight
    M_nominal               = 2404, -- [kg] Standard combat flight weight
    M_max                   = 2548, -- [kg] Maximum permissible takeoff weight (MTOW)
    M_fuel_max              = 303, -- [kg] Full internal fuel capacity mass
    wing_area               = 23.57, -- [m^2] Reference wing gross planform area
    wing_span               = 12.81, -- [m] Tip-to-tip wingspan
    wing_type               = 0, -- [enum] 0 = Straight / Trapezoidal wing
    length                  = 8.84, -- [m] Overall fuselage length
    height                  = 3.36, -- [m] Ground parked height

    -- Flight Test & AI Operational Airspeeds (TAS / CAS)
    V_max_sea_level         = 87.5, -- [m/s] Maximum level speed at sea level (TAS)
    V_max_h                 = 93.1, -- [m/s] Maximum level speed at critical supercharger altitude (TAS)
    V_max_altitude          = 93.1, -- [m/s] Backward compatibility alias for V_max_h
    V_opt                   = 56.9, -- [m/s] Optimal cruise speed (0.65 * V_max_sea_level)
    V_take_off              = 38.0, -- [m/s] Takeoff rotation airspeed
    V_land                  = 41.2, -- [m/s] Landing approach airspeed
    Vy_max                  = 6.1, -- [m/s] Initial sea-level rate of climb
    H_max                   = 7376, -- [m] Service ceiling
    Mach_max                = 0.71, -- Maximum permissible dive Mach limit

    -- Static Thrust Ratings for AI & Catapult Calculation (Froude Momentum T0 in kgf)
    thrust_sum_max          = 612, -- [kgf] Maximum military static thrust for AI & catapult calculation
    thrust_sum_ab           = 612, -- [kgf] Identical to thrust_sum_max (no afterburner)

    CAS_min                 = 31.0, -- [m/s] Minimum safe calibrated airspeed
    Ny_min                  = -2.5, -- Minimum allowable G factor
    Ny_max                  = 5.2, -- Maximum structural G limit for AI
    wing_root_chord         = 2.41, -- [m] Theoretical centerline/root chord
    wing_tip_chord          = 1.24, -- [m] Tip chord
    wing_sweep              = 4.0, -- [deg] Quarter-chord sweep angle
    tand_gear_max           = 0.577, -- Gear suspension deflection parameter

    stores_number            = 5,
    Ny_max_e                 = 5.5,
    AOA_take_off             = 0.15,
    bank_angle_max           = 60,
    has_afteburner           = false,
    has_speedbrake           = false,
    average_fuel_consumption = 0.032,

    -- Landing Gear Geometry (measured from t6_texan.blend Frame 200 tire bottoms)
    nose_gear_pos                            = {-3.388, -0.648, 0.000}, -- tailwheel (roueA)
    nose_gear_amortizer_direct_stroke        = 0.0,
    nose_gear_amortizer_reversal_stroke      = 0.0,
    nose_gear_amortizer_normal_weight_stroke = 0.0,
    nose_gear_wheel_diameter                 = 0.273,

    main_gear_pos                            = { 2.297, -1.715, 1.325}, -- main wheels (roueG / roueD)
    main_gear_amortizer_direct_stroke        = 0.0,
    main_gear_amortizer_reversal_stroke      = 0.0,
    main_gear_amortizer_normal_weight_stroke = 0.0,
    main_gear_wheel_diameter                 = 0.672,

    tanker_type               = 0,
    -- AI-CAL v2.5: flaps de despegue de la IA (antes 0.3). Potencia y Cx0 de la IA: SIN calibrar en vuelo.
    flaps_maneuver            = 0.5,
    range                     = 1175,
    RCS                       = 2.4,
    crew                      = 2,
    IR_emission_coeff         = 0.12,
    IR_emission_coeff_ab      = 0,
    wing_tip_pos              = {1.461, -0.281, 6.340},
    brakeshute_name           = 0,
    is_tanker                 = false,
    air_refuel_receptacle_pos = {0, 0, 0},
    engines_count             = 1,
    engines_nozzles = {
        [1] = {
            pos                 = {2.980, -0.220, 0.780},
            elevation           = math.rad(-5.0),
            azimuth             = math.rad(15.0),
            diameter            = 0.11,
            exhaust_length_ab   = 0.0,
            exhaust_length_ab_K = 0.0,
            smokiness_level     = 0.04,
            engine_number       = 1,
        },
    },

    crew_members = {
        [1] = {
            drop_canopy_name     = 0,
            ejection_seat_name   = 0,
            pilot_name           = "pilot_p51",
            drop_parachute_name  = "pilot_p51_parachute",
            pos                  = {1.220, 0.850, 0.000},
            canopy_arg           = 38,
            pilot_body_arg       = 50,
            canopy_pos           = {0.00, 0.00, 0.00},
            canopy_ejection_dir  = {-0.10, 0.20, 0.20},
            ejection_added_speed = {0.0, 1.0, -1.0},
        },
        [2] = {
            drop_canopy_name     = 0,
            ejection_seat_name   = 0,
            pilot_name           = "pilot_p51",
            drop_parachute_name  = "pilot_p51_parachute",
            pos                  = {0.120, 0.850, 0.000},
            canopy_arg           = 38,
            pilot_body_arg       = 50,
            canopy_pos           = {0.00, 0.00, 0.00},
            canopy_ejection_dir  = {-0.10, 0.20, 0.20},
            ejection_added_speed = {0.0, 1.0, -1.0},
        },
    },

    fires_pos = {
        [1]  = { 3.550, -0.090,  0.000}, -- Engine (R-1340 radial)
        [2]  = { 1.850, -0.580,  0.900}, -- Right inner wing fuel tank
        [3]  = { 1.850, -0.580, -0.900}, -- Left inner wing fuel tank
        [4]  = { 1.500, -0.480,  2.600}, -- Right mid wing
        [5]  = { 1.500, -0.480, -2.600}, -- Left mid wing
        [6]  = { 1.350, -0.350,  4.800}, -- Right outer wing
        [7]  = { 1.350, -0.350, -4.800}, -- Left outer wing
        [8]  = { 1.200, -0.250,  0.000}, -- Cockpit / center fuselage
        [9]  = {-2.600,  0.200,  0.000}, -- Aft fuselage / tail
        [10] = { 2.600, -0.400,  0.000}, -- Firewall / oil tank
        [11] = {-1.000, -0.100,  0.000}, -- Mid fuselage
    },

    LandRWCategories = {
        [1] = { Name = "Runway" },
        [2] = { Name = "GrassRunway" },
    },
    TakeOffRWCategories = {
        [1] = { Name = "Runway" },
        [2] = { Name = "GrassRunway" },
    },

    SingleChargeTotal   = 0,
    CMDS_Incrementation = 0,
    ChaffDefault        = 0,
    ChaffChargeSize     = 0,
    FlareDefault        = 0,
    FlareChargeSize     = 0,
    CMDS_Edit           = false,

    detection_range_max  = 0,
    radar_can_see_ground = false,
    CanopyGeometry       = makeAirplaneCanopyGeometry(LOOK_GOOD, LOOK_GOOD, LOOK_GOOD),
    Sensors              = {},
    HumanRadio = {
        frequency    = 127.5,
        editable     = true,
        minFrequency = 100.000,
        maxFrequency = 156.000,
        modulation   = MODULATION_AM,
    },

    -- =========================================================================
    -- INTERNAL ARMAMENT (3x .30-06 AN/M2: 1x Cowl Synchro + 2x Wing)
    -- =========================================================================
    Guns = {
        -- Right forward fuselage synchronized .30 cal
        PTO_AT6_Browning_30({
            name                  = "AT6_Cowl_30cal_R",
            muzzle_pos_connector  = "Gun_point_1",
            muzzle_pos            = {3.240, 0.530, 0.240},
            ejector_pos_connector = "ejector_1",
            ejector_pos           = {2.400, 0.200, 0.240},
            supply_position       = {2.400, 0.250, 0.240},
            rates                 = {1000},
            effect_arg_number     = 350,
            count                 = 300,
        }),
        -- Left wing .30 cal
        PTO_AT6_Browning_30({
            name                  = "AT6_Wing_30cal_L",
            muzzle_pos_connector  = "Gun_point_2",
            muzzle_pos            = {2.781, -0.560, -2.350},
            ejector_pos_connector = "ejector_2",
            ejector_pos           = {2.131, -0.780, -2.350},
            supply_position       = {1.900, -0.600, -2.350},
            azimuth_initial       = -0.005,
            rates                 = {1200},
            effect_arg_number     = 350,
            count                 = 300,
        }),
        -- Right wing .30 cal
        PTO_AT6_Browning_30({
            name                  = "AT6_Wing_30cal_R",
            muzzle_pos_connector  = "Gun_point_3",
            muzzle_pos            = {2.781, -0.560,  2.350},
            ejector_pos_connector = "ejector_3",
            ejector_pos           = {2.131, -0.780,  2.350},
            supply_position       = {1.900, -0.600,  2.350},
            azimuth_initial       =  0.005,
            rates                 = {1200},
            effect_arg_number     = 350,
            count                 = 300,
        }),
    },

    -- =========================================================================
    -- EXTERNAL HARDPOINTS (PYLONS 1-5)
    -- =========================================================================
    Pylons = {
        pylon(1, 0, 0, 0, 0, {use_full_connector_position = true, connector = "PYLON_1", arg = 308, arg_value = 0}, {
            {CLSID = "{AN_M30A1}"},
        }),
        pylon(2, 0, 0, 0, 0, {use_full_connector_position = true, connector = "PYLON_2", arg = 309, arg_value = 0}, {
            {CLSID = "{AN_M30A1}"},
            {CLSID = "{AN_M57}"},
        }),
        pylon(3, 0, 0, 0, 0, {use_full_connector_position = true, connector = "PYLON_3", arg = 310, arg_value = 0}, {
            {CLSID = "{AN_M30A1}"},
            {CLSID = "{AN_M57}"},
        }),
        pylon(4, 0, 0, 0, 0, {use_full_connector_position = true, connector = "PYLON_4", arg = 311, arg_value = 0}, {
            {CLSID = "{AN_M30A1}"},
        }),
        pylon(5, 0, 0, 0, 0, {use_full_connector_position = true, connector = "PYLON_5", arg = 312, arg_value = 0}, {
            {CLSID = "{AN_M30A1}"},
            {CLSID = "{AN_M57}"},
        }),
    },

    Tasks = {
        aircraft_task(CAS),
        aircraft_task(GroundAttack),
        aircraft_task(AFAC),
        aircraft_task(Reconnaissance),
        aircraft_task(AntishipStrike),
        aircraft_task(CAP),
        aircraft_task(Escort),
    },
    DefaultTask = aircraft_task(CAS),

    -- --------------------------------------------------------------------------------------------------------
    -- 2. STANDARD FLIGHT MODEL (SFM) AERODYNAMICS (SFM_Data.aerodynamics) v2.45
    -- --------------------------------------------------------------------------------------------------------
    SFM_Data = {
        aerodynamics = {
            -- Control authority & stability derivatives (DCS convention)
            Cy0         = 0.2007, -- Zero-AoA 3D Wing Lift Coefficient (Rigorous Formulation)
            Mzalfa      = 4.8000, -- Pitch moment stability derivative (positive in DCS)
            Mzalfadt    = 1.1280, -- Pitch rate damping factor (positive in DCS)
            kjx         = 3.0848, -- Roll inertia factor
            kjz         = 0.0024, -- Yaw directional stability factor
            Czbe        = -0.0136, -- Directional weathercock side force derivative

            -- Drag & high-lift coefficients
            cx_gear     = 0.0170, -- Landing gear parasite drag increment
            cx_flap     = 0.0588, -- Landing flaps parasite drag increment
            cy_flap     = 0.3797, -- Landing flaps maximum lift increment
            cx_brk      = 0.0000, -- Airbrake / dive flap parasite drag increment

            table_data = {
                --      M     Cx0      Cya      B       B4     Omxmax  Aldop  Cymax
                [1]  = {0.00, 0.03022, 0.074, 0.06671, 0.30468, 0.040, 10.08, 0.990}, -- Static / Taxi
                [2]  = {0.08, 0.03022, 0.075, 0.06714, 0.21328, 0.283, 12.47, 1.162}, -- Clean Stall Speed (Vs) / Deep Dogfight
                [3]  = {0.15, 0.02950, 0.075, 0.06825, 0.18281, 0.607, 13.93, 1.267}, -- Zoom Climb Threshold / Final Approach
                [4]  = {0.24, 0.02868, 0.077, 0.07079, 0.10664, 0.890, 14.62, 1.320}, -- Corner Speed / Optimal Sustained Turn
                [5]  = {0.34, 0.02794, 0.078, 0.07543, 0.07922, 1.012, 14.52, 1.294}, -- High Energy Combat / Peak Roll Rate
                [6]  = {0.44, 0.02747, 0.078, 0.08273, 0.06094, 0.708, 13.14, 1.122}, -- Max Level Speed (Vmax) / Fast Cruise
                [7]  = {0.55, 0.02747, 0.078, 0.09564, 0.12187, 0.367,  9.76, 0.858}, -- Dive Entry (Vne) / Heavy Control Stiffening
                [8]  = {0.65, 0.02761, 0.078, 0.11552, 0.30468, 0.190,  6.89, 0.634}, -- Wave Drag Onset (M_CR) / Roll Lockout
                [9]  = {0.75, 0.03801, 0.061, 0.15248, 1.21873, 0.101,  5.68, 0.422}, -- Transonic Drag Divergence (M_DD)
                [10] = {0.85, 0.10749, 0.041, 0.24040, 4.87490, 0.038,  4.58, 0.238}, -- Terminal Structural Shock / Safety Limit
            }, -- end of table_data
        }, -- end of aerodynamics

        -- ----------------------------------------------------------------------------------------------------
        -- 3. PISTON ENGINE & SUPERCHARGER SPECIFICATION (SFM_Data.engine, typeng = 2)
        -- ----------------------------------------------------------------------------------------------------
        engine = {
            Nominal_RPM           = 2250.0, -- Full Throttle Rated Crankshaft RPM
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
            cylinder_firing_order = {1, 3, 5, 7, 9, 2, 4, 6, 8},

            -- Mechanical & Thermodynamic Engine Dimensions
            Displ                 = 22.02, -- [L] Engine displacement in liters
            Stroke                = 0.146, -- [m] Piston stroke in meters
            V_pist_0              = 10.95, -- [m/s] Mean linear piston velocity at nominal METO RPM
            k_Eps                 = 6.00, -- Geometric cylinder compression ratio
            k_gearbox             = 1.00, -- Engine/propeller gearbox reduction ratio

            -- Supercharger & Intake Manifold Pressure Regulation
            hMaxEng               = 1.5, -- [km] Critical full-throttle altitude
            k_boost               = 1.15, -- Supercharger boost stage multiplier
            k_cfug                = 0.0015, -- Centrifugal compressor pressure rise factor
            k_vel                 = 0.011, -- Intake ram air recovery factor
            k_adiab_1             = 0.0379, -- Supercharger Stage 1 charge heating coefficient
            k_adiab_2             = 0.0379, -- Supercharger Stage 2 charge heating coefficient
            k_after_cool          = 0.000, -- Engine intercooling booster efficiency
            MAX_Manifold_P_1      = 101600, -- [Pa] Max continuous/METO manifold pressure
            MAX_Manifold_P_2      = 121900, -- [Pa] Military dry takeoff manifold pressure
            MAX_Manifold_P_3      = 121900, -- [Pa] WEP wet emergency manifold pressure

            -- Deactivation of Linear Power Derivatives (Dynamic Simulation Enforcement)
            dpdh_m                = 1800, -- [Pa/m]
            dpdh_f                = 1800, -- [Pa/m]
            cemax                 = 0.37, -- [kg/s] Fuel consumption parameter
            cefor                 = 0.37, -- [kg/s] WEP fuel consumption parameter

            -- Thrust Table (Mach vs Available Thrust Pmax/Pfor in Newtons)
            table_data = {
                --      M     Pmax (N)
                [1]  = {0.00, 6006.8}, -- Static Takeoff Thrust
                [2]  = {0.08, 5711.9}, -- Takeoff Roll
                [3]  = {0.15, 5406.1}, -- Climb Accel
                [4]  = {0.24, 5033.7}, -- Combat Climb
                [5]  = {0.34, 4655.3}, -- Fast Cruise
                [6]  = {0.44, 4282.8}, -- Near Vne
                [7]  = {0.55, 3952.5}, -- High Speed Dive
                [8]  = {0.65, 3730.2}, -- Dive Compressibility
                [9]  = {0.75, 3586.1}, -- Transonic Buffeting
                [10] = {0.85, 2841.2}, -- Propeller Windmilling Limit
            }, -- end of engine table_data

            -- Cooling, Friction & Governor Dynamics
            dcx_eng               = 0.017, -- Engine cooling and momentum intake drag
            Nu_0                  = 1.20, -- Propeller static thrust coefficient at V=0
            Nu_1                  = 0.86, -- Propeller advance ratio (J) decay coefficient
            Nu_2                  = 0.0010, -- Helical tip Mach shock loss coefficient
            N_indic_0             = 450000, -- [W] Indicated thermodynamic power
            N_fr_0                = 0.040, -- Static mechanical friction mean effective pressure
            N_fr_1                = 0.001, -- Viscous friction decay with piston speed
            P_oil                 = 495438, -- [Pa] Engine oil operating pressure
            k_oil                 = 0.00004, -- Oil viscosity shearing resistance
            k_piston              = 3000, -- IMEP piston velocity scaler
            k_reg                 = 0.0050, -- Constant-speed governor tracking gain
            prop_direction        = 1, -- Propeller rotation direction from Engine_Database
            Init_Mom              = 220, -- [N*m] Starter cranking torque
            D_prop                = 2.74, -- [m] Propeller disc tip-to-tip diameter
            MOI_prop              = 22.0, -- [kg*m^2] Propeller polar mass moment of inertia
            prop_pitch_min        = 16.0, -- [deg] Fine pitch limit for takeoff
            prop_pitch_max        = 42.0, -- [deg] Coarse pitch limit for dive/cruise
            prop_pitch_feather    = 85.0, -- [deg] Feathered streamlined pitch angle
            prop_blades_count     = 2, -- Propeller blade count

        }, -- end of engine
    }, -- end of SFM_Data

    -- ============================================================================================================
    -- NORTH AMERICAN AT-6D TEXAN - CANONICAL DAMAGE MODEL (39 COLLISION SHELLS)
    -- Matched strictly 1:1 to exported t6_texan_collision.edm COLLISION_SHELL meshes
    -- Crash-proof configuration: args = {-1} on all collision cells (no unmapped debris assertions)
    -- X-ray: every innards id is a mesh inside Shapes/t6_texan_XRay.edm (t6_build_xray.py)
    -- ============================================================================================================
    Damage = verbose_to_dmg_properties({
        -- 1. NOSE, R-1340 RADIAL ENGINE & PROPELLER
        ["NOSE_CENTER"] = {
            critical_damage = 3.2,
            args = {-1},
            damage_boundary = 0.18,
            droppable = false,
            construction = {durability = 1.6, skin = "Aluminum", thickness = 0.0012},
            children = {"ENGINE", "ROTOR"},
        },
        ["NOSE_LEFT_SIDE"] = {
            critical_damage = 3.4,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 1.7, skin = "Aluminum", thickness = 0.0012},
            innards = {
                { id = "XEng0Supercharger", skin = "Steel", wall = 0.004 }, -- Blower and accessory case
                { id = "XEng0OilTank0", skin = "Aluminum", wall = 0.003 }, -- Oil tank ahead of the firewall
            },
        },
        ["NOSE_RIGHT_SIDE"] = {
            critical_damage = 3.4,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 1.7, skin = "Aluminum", thickness = 0.0012},
            innards = {
                { id = "XGun-100", skin = "Steel", wall = 0.006 }, -- Synchronised .30 cowl gun
                { id = "XAmmoBox-100", skin = "Aluminum", wall = 0.002 },
            },
        },
        ["NOSE_BOTTOM"] = {
            critical_damage = 3.2,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 1.6, skin = "Aluminum", thickness = 0.0012},
            innards = {
                { id = "XEng0OilRadiator0", skin = "Steel", wall = 0.002 }, -- Oil cooler
            },
        },
        ["ENGINE"] = {
            critical_damage = 6.5,
            args = {-1},
            damage_boundary = 0.12,
            droppable = false,
            refractory = false,
            construction = {durability = 3.5, skin = "CastIron", thickness = 0.012, spar = "Rod"},
            failures = {
                { "ENG0_OIL_RADIATOR_0_PIERCED", 0.55 },
                { "ENG0_OIL_HOSE_0_LEAK",        0.40 },
                { "ENG0_JAMMED",                 0.18 },
            },
            innards = {
                { id = "XEng0Case", skin = "CastIron", wall = 0.015 }, -- P&W R-1340 Wasp, 9-cylinder radial
            },
        },
        ["ROTOR"] = {
            critical_damage = 1.8,
            args = {-1},
            droppable = false,
            construction = {durability = 1.3, skin = "Steel", thickness = 0.0035, spar = "Rod"},
        },

        -- 2. TANDEM COCKPIT & FORWARD CABIN
        ["COCKPIT"] = {
            critical_damage = 4.0,
            args = {-1},
            damage_boundary = 0.22,
            droppable = false,
            construction = {durability = 2.0, skin = "Glass", thickness = 0.0030, spar = "Truss"},
            innards = {
                { id = "XCrew0" }, -- Front-seat pilot torso
                { id = "XCrew0H" }, -- Pilot head
            },
        },
        ["CABIN_LEFT_SIDE"] = {
            critical_damage = 4.2,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 2.1, skin = "Aluminum", thickness = 0.0013, spar = "Truss"},
            children = {"NOSE_LEFT_SIDE", "COCKPIT"},
        },
        ["CABIN_RIGHT_SIDE"] = {
            critical_damage = 4.2,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 2.1, skin = "Aluminum", thickness = 0.0013, spar = "Truss"},
            children = {"NOSE_RIGHT_SIDE"},
        },
        ["CABIN_BOTTOM"] = {
            critical_damage = 4.5,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 2.3, skin = "Aluminum", thickness = 0.0014, spar = "Truss"},
            children = {"NOSE_CENTER", "NOSE_BOTTOM"},
            innards = {
                { id = "XCtrlCrew0Stick", skin = "Steel", wall = 0.025 }, -- Front control stick
            },
        },

        -- 3. MID & AFT FUSELAGE
        ["FUSELAGE_LEFT_SIDE"] = {
            critical_damage = 4.4,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 2.1, skin = "Aluminum", thickness = 0.0012, spar = "Truss"},
            children = {"TAIL_LEFT_SIDE"},
            innards = {
                { id = "XCtrlLineElevator", skin = "Steel", wall = 0.002, plenum = 0.001 },
            },
        },
        ["FUSELAGE_RIGHT_SIDE"] = {
            critical_damage = 4.4,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 2.1, skin = "Aluminum", thickness = 0.0012, spar = "Truss"},
            children = {"TAIL_RIGHT_SIDE"},
            innards = {
                { id = "XCtrlLineRudder", skin = "Steel", wall = 0.002, plenum = 0.001 },
            },
        },
        ["FUSELAGE_BOTTOM"] = {
            critical_damage = 4.2,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 2.0, skin = "Aluminum", thickness = 0.0012, spar = "Truss"},
            children = {"TAIL_BOTTOM"},
        },

        -- 4. PORT (LEFT) WING & CONTROL SURFACES
        ["WING_L_IN"] = {
            critical_damage = 6.8,
            args = {-1},
            damage_boundary = 0.15,
            droppable = false,
            construction = {durability = 3.0, skin = "Aluminum", thickness = 0.0013, spar = "FlangeBeam"},
            children = {"WING_L_CENTER", "FLAP_L", "WHEEL_L"},
            fuel_tank = {critical_damage = 2.0, volume = 210.0, integrity_loss_rate = 0.35},
            failures = {
                { "FUEL_TANK_00_MINOR_LEAK",  0.35 },
                { "FUEL_TANK_00_MEDIUM_LEAK", 0.22 },
                { "FUEL_TANK_00_MAJOR_LEAK",  0.12 },
                { "FUEL_TANK_00_FIRE",        0.18 },
                { "FUEL_TANK_00_EXPLODED",    0.04 },
            },
            innards = {
                { count = 2, durability = 1.2, id = "XSparWLHIn", plenum = 0.22, skin = "Aluminum", wall = 0.009 },
                { id = "XFuelTank1", skin = "Aluminum", wall = 0.002 }, -- Center-section fuel tank (not self-sealing)
                { id = "XUCShockLH", skin = "Steel", wall = 0.006 },
                { id = "XUCWheelDrumLH", skin = "Steel", wall = 0.006 },
            },
        },
        ["WING_L_CENTER"] = {
            critical_damage = 5.2,
            args = {-1},
            damage_boundary = 0.15,
            droppable = false,
            construction = {durability = 2.4, skin = "Aluminum", thickness = 0.0011, spar = "FlangeBeam"},
            children = {"WING_L_OUT"},
            innards = {
                { count = 2, durability = 1.0, id = "XSparWLHMid", plenum = 0.2, skin = "Aluminum", wall = 0.008 },
                { id = "XGun-101", skin = "Steel", wall = 0.006 }, -- .30 wing gun
                { id = "XAmmoBox-101", skin = "Aluminum", wall = 0.002 },
                { id = "XCtrlLineAileronLH", skin = "Steel", wall = 0.002, plenum = 0.001 },
            },
        },
        ["WING_L_OUT"] = {
            critical_damage = 3.8,
            args = {-1},
            damage_boundary = 0.15,
            droppable = false,
            construction = {durability = 1.8, skin = "Aluminum", thickness = 0.0009, spar = "FlangeBeam"},
            children = {"AILERON_L"},
            innards = {
                { count = 2, durability = 0.8, id = "XSparWLHOut", plenum = 0.16, skin = "Aluminum", wall = 0.006 },
            },
        },
        ["AILERON_L"] = {
            critical_damage = 1.5,
            args = {-1},
            damage_boundary = 0.50,
            droppable = false,
            construction = {durability = 0.80, skin = "Fabric", thickness = 0.0005, spar = "Truss"},
        },
        ["FLAP_L"] = {
            critical_damage = 2.2,
            args = {-1},
            damage_boundary = 0.45,
            droppable = false,
            construction = {durability = 1.3, skin = "Aluminum", thickness = 0.0010},
        },

        -- 5. STARBOARD (RIGHT) WING & CONTROL SURFACES
        ["WING_R_IN"] = {
            critical_damage = 6.8,
            args = {-1},
            damage_boundary = 0.15,
            droppable = false,
            construction = {durability = 3.0, skin = "Aluminum", thickness = 0.0013, spar = "FlangeBeam"},
            children = {"WING_R_CENTER", "FLAP_R", "WHEEL_R"},
            fuel_tank = {critical_damage = 2.0, volume = 210.0, integrity_loss_rate = 0.35},
            failures = {
                { "FUEL_TANK_01_MINOR_LEAK",  0.35 },
                { "FUEL_TANK_01_MEDIUM_LEAK", 0.22 },
                { "FUEL_TANK_01_MAJOR_LEAK",  0.12 },
                { "FUEL_TANK_01_FIRE",        0.18 },
                { "FUEL_TANK_01_EXPLODED",    0.04 },
            },
            innards = {
                { count = 2, durability = 1.2, id = "XSparWRHIn", plenum = 0.22, skin = "Aluminum", wall = 0.009 },
                { id = "XFuelTank2", skin = "Aluminum", wall = 0.002 }, -- Center-section fuel tank (not self-sealing)
                { id = "XUCShockRH", skin = "Steel", wall = 0.006 },
                { id = "XUCWheelDrumRH", skin = "Steel", wall = 0.006 },
            },
        },
        ["WING_R_CENTER"] = {
            critical_damage = 5.2,
            args = {-1},
            damage_boundary = 0.15,
            droppable = false,
            construction = {durability = 2.4, skin = "Aluminum", thickness = 0.0011, spar = "FlangeBeam"},
            children = {"WING_R_OUT"},
            innards = {
                { count = 2, durability = 1.0, id = "XSparWRHMid", plenum = 0.2, skin = "Aluminum", wall = 0.008 },
                { id = "XGun-102", skin = "Steel", wall = 0.006 }, -- .30 wing gun
                { id = "XAmmoBox-102", skin = "Aluminum", wall = 0.002 },
                { id = "XCtrlLineAileronRH", skin = "Steel", wall = 0.002, plenum = 0.001 },
            },
        },
        ["WING_R_OUT"] = {
            critical_damage = 3.8,
            args = {-1},
            damage_boundary = 0.15,
            droppable = false,
            construction = {durability = 1.8, skin = "Aluminum", thickness = 0.0009, spar = "FlangeBeam"},
            children = {"AILERON_R"},
            innards = {
                { count = 2, durability = 0.8, id = "XSparWRHOut", plenum = 0.16, skin = "Aluminum", wall = 0.006 },
            },
        },
        ["AILERON_R"] = {
            critical_damage = 1.5,
            args = {-1},
            damage_boundary = 0.50,
            droppable = false,
            construction = {durability = 0.80, skin = "Fabric", thickness = 0.0005, spar = "Truss"},
        },
        ["FLAP_R"] = {
            critical_damage = 2.2,
            args = {-1},
            damage_boundary = 0.45,
            droppable = false,
            construction = {durability = 1.3, skin = "Aluminum", thickness = 0.0010},
        },

        -- 6. TAIL UNIT & EMPENNAGE
        ["TAIL_LEFT_SIDE"] = {
            critical_damage = 3.8,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 1.8, skin = "Aluminum", thickness = 0.0010},
            children = {"TAIL"},
        },
        ["TAIL_RIGHT_SIDE"] = {
            critical_damage = 3.8,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 1.8, skin = "Aluminum", thickness = 0.0010},
        },
        ["TAIL_BOTTOM"] = {
            critical_damage = 3.6,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 1.7, skin = "Aluminum", thickness = 0.0010},
        },
        ["TAIL"] = {
            critical_damage = 4.6,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 2.1, skin = "Aluminum", thickness = 0.0011, spar = "Truss"},
            children = {"FIN_L_BOTTOM", "STABILIZER_L_IN", "STABILIZER_R_IN", "WHEEL_REAR"},
        },
        ["FIN_L_BOTTOM"] = {
            critical_damage = 3.0,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 1.5, skin = "Aluminum", thickness = 0.0009, spar = "FlangeBeam"},
            children = {"FIN_L_TOP"},
            innards = {
                { count = 2, durability = 0.9, id = "XSparKeelIn", plenum = 0.18, skin = "Aluminum", wall = 0.006 },
            },
        },
        ["FIN_L_TOP"] = {
            critical_damage = 2.2,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 1.1, skin = "Aluminum", thickness = 0.0008, spar = "FlangeBeam"},
            children = {"RUDDER"},
            innards = {
                { count = 2, durability = 0.7, id = "XSparKeelOut", plenum = 0.14, skin = "Aluminum", wall = 0.005 },
            },
        },
        ["RUDDER"] = {
            critical_damage = 1.5,
            args = {-1},
            damage_boundary = 0.50,
            droppable = false,
            construction = {durability = 0.75, skin = "Fabric", thickness = 0.0005, spar = "Truss"},
        },
        ["STABILIZER_L_IN"] = {
            critical_damage = 2.8,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 1.4, skin = "Aluminum", thickness = 0.0009, spar = "FlangeBeam"},
            children = {"STABILIZER_L_OUT", "ELEVATOR_L"},
            innards = {
                { count = 2, durability = 0.8, id = "XSparStabLHIn", plenum = 0.16, skin = "Aluminum", wall = 0.005 },
            },
        },
        ["STABILIZER_L_OUT"] = {
            critical_damage = 2.0,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 1.0, skin = "Aluminum", thickness = 0.0008, spar = "FlangeBeam"},
        },
        ["ELEVATOR_L"] = {
            critical_damage = 1.4,
            args = {-1},
            damage_boundary = 0.50,
            droppable = false,
            construction = {durability = 0.70, skin = "Fabric", thickness = 0.0005, spar = "Truss"},
        },
        ["STABILIZER_R_IN"] = {
            critical_damage = 2.8,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 1.4, skin = "Aluminum", thickness = 0.0009, spar = "FlangeBeam"},
            children = {"STABILIZER_R_OUT", "ELEVATOR_R"},
            innards = {
                { count = 2, durability = 0.8, id = "XSparStabRHIn", plenum = 0.16, skin = "Aluminum", wall = 0.005 },
            },
        },
        ["STABILIZER_R_OUT"] = {
            critical_damage = 2.0,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 1.0, skin = "Aluminum", thickness = 0.0008, spar = "FlangeBeam"},
        },
        ["ELEVATOR_R"] = {
            critical_damage = 1.4,
            args = {-1},
            damage_boundary = 0.50,
            droppable = false,
            construction = {durability = 0.70, skin = "Fabric", thickness = 0.0005, spar = "Truss"},
        },

        -- 7. UNDERCARRIAGE (LANDING GEAR)
        ["WHEEL_L"] = {
            critical_damage = 2.8,
            args = {-1},
            damage_boundary = 1.0,
            droppable = false,
            refractory = true,
            construction = {durability = 1.8, skin = "Steel", thickness = 0.0045, spar = "Rod"},
        },
        ["WHEEL_R"] = {
            critical_damage = 2.8,
            args = {-1},
            damage_boundary = 1.0,
            droppable = false,
            refractory = true,
            construction = {durability = 1.8, skin = "Steel", thickness = 0.0045, spar = "Rod"},
        },
        ["WHEEL_REAR"] = {
            critical_damage = 1.6,
            args = {-1},
            damage_boundary = 1.0,
            droppable = false,
            refractory = true,
            construction = {durability = 1.2, skin = "Steel", thickness = 0.0030, spar = "Rod"},
        },
    }),

    DamageParts = {},

    -- =========================================================================
    -- LIGHTS SPECIFICATIONS (matched to t6_texan.blend connectors)
    -- =========================================================================
    lights_data = {
        typename = "collection",
        lights = {
            [2] = {
                typename = "collection",
                lights = {
                    {
                        typename          = "spotlight",
                        connector         = "MAIN_SPOT_PTR",
                        argument          = 208,
                        dir_correction    = {elevation = math.rad(-4)},
                        dont_change_color = false,
                    },
                },
            },
            [3] = {
                typename = "collection",
                lights = {
                    {typename = "omnilight", connector = "BANO_1", color = {0.99, 0.11, 0.30}, pos_correction = {0, 0, 0}, argument = 190},
                    {typename = "omnilight", connector = "BANO_2", color = {0.00, 0.894, 0.60}, pos_correction = {0, 0, 0}, argument = 191},
                    {typename = "omnilight", connector = "BANO_0", color = {1.00, 1.00, 1.00}, pos_correction = {0, 0, 0}, argument = 203},
                },
            },
        },
    },
}

add_aircraft(AT6_Texan)
