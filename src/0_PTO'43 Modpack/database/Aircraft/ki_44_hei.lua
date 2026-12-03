-- ============================================================================================================
-- DCS WORLD COMPLETE AIRCRAFT DEFINITION & SFM SPECIFICATION (Master Suite v2.45)
-- GENERATED FOR: Ki-44-II Shoki
-- THEATER & PROVENANCE: Pacific Theater (PTO) | Imperial Japan (IJA) (1943)
-- INSTALLED ENGINE POWERTRAIN: Nakajima Ha-109
-- ARCHITECTURE: Canonical SFM Standard
-- ============================================================================================================

local _ = _ or function(str) return str end
local CAT_GUN_MOUNT = CAT_GUN_MOUNT or 8
local WSTYPE_PLACEHOLDER  = WSTYPE_PLACEHOLDER or 0   -- keep DCS magic value (a literal 0 made loadouts collide: DUPLICATE not allowed)

-- ------------------------------------------------------------------------------------------------------------
-- LOCAL GUN MOUNT CONSTRUCTORS (Referencing Centralized PTO '43 Shells)
-- ------------------------------------------------------------------------------------------------------------
local function Ki44_Ho103_Nose(tbl)
    tbl.category                = CAT_GUN_MOUNT
    tbl.name                    = "Ki44_Ho103_127mm"
    tbl.display_name            = _("12.7mm Ho-103 Cowling Gun")
    tbl.supply                  = {
        shells = {"PTO_127mm_Ho103"},
        mixes  = {{1}},
        count  = tbl.count or 250,
    }
    tbl.gun                     = {
        max_burst_length = 250,
        rates            = {400},
        recoil_coeff     = 0.9,
        barrels_count    = 1,
    }
    tbl.aft_gun_mount           = false
    tbl.effective_fire_distance = 800
    tbl.drop_cartridge          = 204
    tbl.muzzle_pos              = tbl.muzzle_pos or {0.0, 0.0, 0.0}
    tbl.azimuth_initial         = tbl.azimuth_initial or 0.0
    tbl.elevation_initial       = tbl.elevation_initial or 0.0
    tbl.supply_position         = tbl.supply_position or {0.0, 0.0, 0.0}
    tbl.ejector_pos             = tbl.ejector_pos or {-0.3, -0.2, 0.0}
    tbl.ejector_dir             = {0.0, -1.0, 0.0}
    tbl.effects                 = tbl.effects or {
        { name = "FireEffect", arg = tbl.effect_arg_number or 432 },
        { name = "SmokeEffect" },
    }
    if declare_weapon then declare_weapon(tbl) end
    return tbl
end

local function Ki44_Ho5_Wing(tbl)
    tbl.category                = CAT_GUN_MOUNT
    tbl.name                    = "Ki44_Ho5_20mm"
    tbl.display_name            = _("20mm Ho-5 Wing Cannon")
    tbl.supply                  = {
        shells = {"PTO_20mm_Ho5_HE"},
        mixes  = {{1}},
        count  = tbl.count or 150,
    }
    tbl.gun                     = {
        max_burst_length = 150,
        rates            = {750},
        recoil_coeff     = 1.1,
        barrels_count    = 1,
    }
    tbl.aft_gun_mount           = false
    tbl.effective_fire_distance = 1000
    tbl.drop_cartridge          = 204
    tbl.muzzle_pos              = tbl.muzzle_pos or {0.0, 0.0, 0.0}
    tbl.azimuth_initial         = tbl.azimuth_initial or 0.0
    tbl.elevation_initial       = tbl.elevation_initial or 0.0
    tbl.supply_position         = tbl.supply_position or {0.0, 0.0, 0.0}
    tbl.ejector_pos             = tbl.ejector_pos or {-0.4, -0.2, 0.0}
    tbl.ejector_dir             = {0.0, -1.0, 0.0}
    tbl.effects                 = tbl.effects or {
        { name = "FireEffect", arg = tbl.effect_arg_number or 434 },
        { name = "SmokeEffect" },
    }
    if declare_weapon then declare_weapon(tbl) end
    return tbl
end

-- ------------------------------------------------------------------------------------------------------------
-- MAIN AIRCRAFT TABLE
-- ------------------------------------------------------------------------------------------------------------
ki_44_hei = {
    Name                = 'ki_44_hei',
    DisplayName         = _('[PTO43] Ki-44-II Hei Shōki'),
    HumanCockpit        = false,
    HumanCockpitPath    = current_mod_path .. '/Cockpit/',
    Picture             = "ki_44_hei.png",
    Rate                = 20,
    Shape               = "ki_44_hei",
	XRayShape           = "ki-44_X-Ray",
	propellorShapeType  = "3ARG_PROC_BLUR",
	propellorShapeName  = "ki_44_hei_blade.FBX", -- pala propia Ki-44 3.00 m (+Y radial, CW desde cabina, arg 407/475)
	propellorShapeBlurX = 1.0,
	
    shape_table_data = {
        {
            file        = 'ki_44_hei',
            life        = 18,
            vis         = 3,
            desrt       = 'ki_44_hei-COLLISION',
            fire        = { 300, 2 },
            username    = 'ki_44_hei',
            index       = WSTYPE_PLACEHOLDER,
        },
        {
            name        = "ki_44_hei-COLLISION",
            file        = "ki_44_hei-COLLISION",
            fire        = { 240, 2 },
        },
    },

    mapclasskey         = "P0091000024",
    attribute           = {wsType_Air, wsType_Airplane, wsType_Fighter, WSTYPE_PLACEHOLDER, "Battleplanes"},
    Categories          = {"{78EFB7A2-FD52-4b57-A6A6-3BF0E1D6555F}", "Interceptor", "Fighter"},
    LandRWCategories    = {},
    TakeOffRWCategories = {},

-- ------------------------------------------------------------------------------------------------------------
-- 1. PRIMARY GENERAL & AI PARAMETERS (DCS Core Aircraft Attributes)
-- ------------------------------------------------------------------------------------------------------------
M_empty                 = 2105, -- [kg] Operational empty weight
M_nominal               = 2764, -- [kg] Standard combat flight weight
M_max                   = 2995, -- [kg] Maximum permissible takeoff weight (MTOW)
M_fuel_max              = 410, -- [kg] Full internal fuel capacity mass
wing_area               = 15.00, -- [m^2] Reference wing gross planform area
wing_span               = 9.45, -- [m] Tip-to-tip wingspan
wing_type               = 0, -- [enum] 0 = Straight / Trapezoidal wing   (0 = Trapezoidal / Elliptical)
length                  = 8.80, -- [m] Overall fuselage length
height                  = 3.34, -- [m] Ground parked height

-- Flight Test & AI Operational Airspeeds (TAS / CAS)
V_max_sea_level         = 250, -- [m/s] Maximum level speed at sea level (TAS)
V_max_h                 = 212, -- [m/s] Maximum level speed at critical supercharger altitude (TAS)
V_max_altitude          = 212, -- [m/s] Backward compatibility alias for V_max_h
V_opt                   = 95.7, -- [m/s] Optimal cruise speed (0.65 * V_max_sea_level)
V_take_off              = 54.3, -- [m/s] Takeoff rotation airspeed
V_land                  = 58.9, -- [m/s] Landing approach airspeed
Vy_max                  = 20.0, -- [m/s] Initial sea-level rate of climb
H_max                   = 11200, -- [m] Service ceiling
Mach_max                = 0.71, -- Maximum permissible dive Mach limit

-- Static Thrust Ratings for AI & Catapult Calculation (Froude Momentum T0 in kgf)
thrust_sum_max          = 1180, -- [kgf] Maximum military static thrust for AI & catapult calculation
thrust_sum_ab           = 1180, -- [kgf] Identical to thrust_sum_max (no afterburner)

CAS_min                 = 41.1, -- [m/s] Minimum safe calibrated airspeed
Ny_min                  = -3.5, -- Minimum allowable G factor
Ny_max                  = 7.0, -- Maximum structural G limit for AI
wing_root_chord         = 2.05, -- [m] Theoretical centerline/root chord
wing_tip_chord          = 1.05, -- [m] Tip chord
wing_sweep              = 3.0, -- [deg] Quarter-chord sweep angle
tand_gear_max           = 0.577, -- Gear suspension deflection parameter

    ------------------------------------------------------------------------------------------------------------
    
    average_fuel_consumption = 0.302,
    has_afteburner           = false,
    has_speedbrake           = false,
    main_gear_pos            = {  0.387, -1.912, 1.321 },
    nose_gear_pos            = { -4.530, -0.875, 0.000 },
    sound_name               = "engine",
    AOA_take_off             = 0.14,
    stores_number            = 2,
    bank_angle_max           = 60,
    tanker_type              = 0,
    flaps_maneuver           = 0.5, -- AI-CAL 2026-11-27: flaps despegue/maniobra IA (antes 0.3)
    range                    = 900,
    RCS                      = 2.0,
    Ny_max_e                 = 7.5,
    IR_emission_coeff        = 0.1,
    IR_emission_coeff_ab     = 0,
    engines_count            = 1,
    wing_tip_pos             = {-0.5, -1.0, 4.72},
    nose_gear_wheel_diameter = 0.200,
    main_gear_wheel_diameter = 0.599,

    engines_nozzles = {
        [1] = {
            pos                 = { 1.45, -0.42,  0.52 },
            elevation           = 0.0,
            diameter            = 0.14,
            exhaust_length_ab   = 0.0,
            exhaust_length_ab_K = 0.0,
        },
        [2] = {
            pos                 = { 1.45, -0.42, -0.52 },
            elevation           = 0.0,
            diameter            = 0.14,
            exhaust_length_ab   = 0.0,
            exhaust_length_ab_K = 0.0,
        },
    },

    crew_size                = 1,
    crew_members = {
        [1] = {
            pilot_name         = "pilot_bf109",
            ejection_seat_name = 0,
            drop_canopy_name   = "F6F5_Canopy", canopy_pos = {0, 0, 0},
            pos                = {-0.85, 0.45, 0.0},
        },
    },

    brakeshute_name          = 0,
    is_tanker                = false,

    fires_pos = {
        [1] = { 1.85, -0.15,  0.00 },
        [2] = { 0.25, -0.22,  1.15 },
        [3] = { 0.25, -0.22, -1.15 },
        [4] = { 0.10, -0.20,  2.30 },
        [5] = { 0.10, -0.20, -2.30 },
        [6] = { 0.00, -0.18,  3.75 },
        [7] = { 0.00, -0.18, -3.75 },
        [8] = {-0.60,  0.10,  0.00 },
        [9] = {-2.85,  0.30,  0.00 },
    },

    SingleChargeTotal        = 0,
    CMDS_Incrementation      = 0,
    ChaffDefault             = 0,
    ChaffChargeSize          = 0,
    FlareDefault             = 0,
    FlareChargeSize          = 0,
    CMDS_Edit                = false,
    chaff_flare_dispenser    = {},

    detection_range_max      = 15,
    radar_can_see_ground     = false,
	CanopyGeometry 			 = makeAirplaneCanopyGeometry(LOOK_GOOD, LOOK_GOOD, LOOK_GOOD),
    Sensors                  = {},
    HumanRadio = {
        frequency    = 127.5,
        editable     = true,
        minFrequency = 100.000,
        maxFrequency = 156.000,
        modulation   = MODULATION_AM
    },

 ------------------------------------------------------------------------------------------------------------
    -- INTERNAL WEAPONRY (Harmonized at 275m Convergence)
    ------------------------------------------------------------------------------------------------------------
    Guns = {
        -- 12.7mm Ho-103 Port (Nose / Cowling - Straight Boresight)
        Ki44_Ho103_Nose({
            muzzle_pos_connector = "Gun_point_02",
            effect_arg_number    = 433,
            azimuth_initial      = 0.0,
            elevation_initial    = 0.35, -- Aligned to gunsight reticle
            supply_position      = {3.755, 0.775, -0.23},
            ejector_pos          = {-1.617, -1.137, -0.23},
        }),

        -- 12.7mm Ho-103 Starboard (Nose / Cowling - Straight Boresight)
        Ki44_Ho103_Nose({
            muzzle_pos_connector = "Gun_point_01",
            effect_arg_number    = 432,
            azimuth_initial      = 0.0,
            elevation_initial    = 0.35, -- Aligned to gunsight reticle
            supply_position      = {3.755, 0.775, 0.23},
            ejector_pos          = {-1.617, -1.137, 0.23},
        }),

        -- 20mm Ho-5 Port Wing (Converging Inward to the Right)
        Ki44_Ho5_Wing({
            muzzle_pos_connector = "Gun_point_04",
            effect_arg_number    = 435,
            azimuth_initial      = 0.41, -- ~0.41 deg inwards
            elevation_initial    = 0.35,
            supply_position      = {1.805, -0.222, -1.965},
            ejector_pos          = {-1.387, -0.15, 0.0},
        }),

        -- 20mm Ho-5 Starboard Wing (Converging Inward to the Left)
        Ki44_Ho5_Wing({
            muzzle_pos_connector = "Gun_point_03",
            effect_arg_number    = 434,
            azimuth_initial      = -0.41, -- ~0.41 deg inwards
            elevation_initial    = 0.35,
            supply_position      = {1.805, -0.222, 1.965},
            ejector_pos          = {-1.387, -0.15, 0.0},
        }),
    },

    ------------------------------------------------------------------------------------------------------------
    -- PYLONS & LOADOUTS
    ------------------------------------------------------------------------------------------------------------
    Pylons = {
        pylon(1, 0, 0.0, -0.30, -1.50, {use_full_connector_position = true, connector = "Pylon_1", arg = 308, DisplayName = "Left Wing Station"}, {
            { CLSID = "ki_44_hei_drop_tank",  arg_value = 0.25 },
            { CLSID = "PTO_JP_TYPE97_30KG",   arg_value = 0.25 },
            { CLSID = "PTO_JP_TYPE97_60KG",   arg_value = 0.25 },
            { CLSID = "PTO_JP_TYPE98_250KG",  arg_value = 0.35 },
            { CLSID = "SC_50",                arg_value = 0.25 },
            { CLSID = "SC_250",               arg_value = 0.35 },
        }),

        pylon(2, 0, 0.0, -0.30, 1.50, {use_full_connector_position = true, connector = "Pylon_2", arg = 309, DisplayName = "Right Wing Station"}, {
            { CLSID = "ki_44_hei_drop_tank",  arg_value = 0.25 },
            { CLSID = "PTO_JP_TYPE97_30KG",   arg_value = 0.25 },
            { CLSID = "PTO_JP_TYPE97_60KG",   arg_value = 0.25 },
            { CLSID = "PTO_JP_TYPE98_250KG",  arg_value = 0.35 },
            { CLSID = "SC_50",                arg_value = 0.25 },
            { CLSID = "SC_250",               arg_value = 0.35 },
        }),
    },

    Tasks = {
        aircraft_task(CAP),
        aircraft_task(Intercept),
        aircraft_task(FighterSweep),
        aircraft_task(Escort),
        aircraft_task(GroundAttack),
		aircraft_task(AntishipStrike),
    },
    DefaultTask = aircraft_task(CAP),

-- ------------------------------------------------------------------------------------------------------------
-- 2. STANDARD FLIGHT MODEL (SFM) AERODYNAMICS (SFM_Data.aerodynamics) v2.45
-- ------------------------------------------------------------------------------------------------------------
SFM_Data = {
    aerodynamics = {
        -- Control authority & stability derivatives (DCS convention)
        Cy0         = 0.1555, -- Zero-AoA 3D Wing Lift Coefficient (Rigorous Formulation)
        Mzalfa      = 4.2000, -- Pitch moment stability derivative (positive in DCS)
        Mzalfadt    = 0.9870, -- Pitch rate damping factor (positive in DCS)
        kjx         = 2.3147, -- Roll inertia factor
        kjz         = 0.0014, -- Yaw directional stability factor
        Czbe        = -0.0195, -- Directional weathercock side force derivative

        -- Drag & high-lift coefficients
        cx_gear     = 0.0224, -- Landing gear parasite drag increment
        cx_flap     = 0.0370, -- Landing flaps parasite drag increment
        cy_flap     = 0.3727, -- Landing flaps maximum lift increment
        cx_brk      = 0.0000, -- Airbrake / dive flap parasite drag increment

        table_data = {
            --      M     Cx0      Cya      B       B4     Omxmax  Aldop  Cymax
            [1]  = {0.00, 0.03697, 0.071, 0.07777, 0.27039, 0.081, 11.18, 1.028}, -- Static / Taxi
            [2]  = {0.08, 0.03697, 0.071, 0.07828, 0.18927, 0.565, 13.78, 1.206}, --Clean Stall Speed (Vs) / Deep Dogfight
            [3]  = {0.15, 0.03610, 0.072, 0.07956, 0.16223, 1.211, 15.36, 1.315}, -- Zoom Climb Threshold / Final Approach
            [4]  = {0.24, 0.03509, 0.073, 0.08253, 0.09464, 1.777, 16.11, 1.370}, -- Corner Speed / Optimal Sustained Turn
            [5]  = {0.34, 0.03417, 0.075, 0.08794, 0.07030, 2.019, 15.78, 1.343}, -- High Energy Combat / Peak Roll Rate
            [6]  = {0.44, 0.03361, 0.078, 0.09645, 0.05408, 1.534, 13.81, 1.165}, -- Max Level Speed (Vmax) / Fast Cruise
            [7]  = {0.55, 0.03361, 0.078, 0.11150, 0.10815, 0.989, 10.29, 0.891}, -- Dive Entry (Vne) / Heavy Control Stiffening
            [8]  = {0.65, 0.03378, 0.075, 0.13467, 0.27039, 0.606, 7.62, 0.658}, -- Wave Drag Onset (M_CR) / Roll Lockout
            [9]  = {0.75, 0.04617, 0.058, 0.17777, 1.08155, 0.323, 6.40, 0.438}, -- Transonic Drag Divergence (M_DD)
            [10] = {0.85, 0.12799, 0.039, 0.28027, 4.32619, 0.121, 5.20, 0.247}, -- Terminal Structural Shock / Safety Limit
        }, -- end of table_data
    }, -- end of aerodynamics

    -- --------------------------------------------------------------------------------------------------------
    -- 3. PISTON ENGINE & SUPERCHARGER SPECIFICATION (SFM_Data.engine, typeng = 2)
    -- --------------------------------------------------------------------------------------------------------
    engine = {
        Nominal_RPM           = 2700.0, -- Full Throttle Rated Crankshaft RPM
        Nmg                   = 23.0, -- [%] Idle RPM Percentage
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
        Displ                 = 37.70, -- [L] Engine displacement in liters
        Stroke                = 0.160, -- [m] Piston stroke in meters
        V_pist_0              = 14.40, -- [m/s] Mean linear piston velocity at nominal METO RPM
        k_Eps                 = 6.70, -- Geometric cylinder compression ratio
        k_gearbox             = 1.56, -- Engine/propeller gearbox reduction ratio

        -- Supercharger & Intake Manifold Pressure Regulation
        hMaxEng               = 5.2, -- [km] Critical full-throttle altitude
        k_boost               = 1.45, -- Supercharger boost stage multiplier
        k_cfug                = 0.0015, -- Centrifugal compressor pressure rise factor
        k_vel                 = 0.014, -- Intake ram air recovery factor
        k_adiab_1             = 0.023, -- Supercharger Stage 1 charge heating coefficient
        k_adiab_2             = 0.045, -- Supercharger Stage 2 charge heating coefficient
        k_after_cool          = 0, -- Engine intercooling booster efficiency
        MAX_Manifold_P_1      = 125000, -- [Pa] Max continuous/METO manifold pressure
        MAX_Manifold_P_2      = 137325, -- [Pa] Military dry takeoff manifold pressure
        MAX_Manifold_P_3      = 137325, -- [Pa] WEP wet emergency manifold pressure

        -- Deactivation of Linear Power Derivatives (Dynamic Simulation Enforcement)
        dpdh_m                = 1800, -- [Pa/m] 
        dpdh_f                = 1800, -- [Pa/m] 
        cemax                 = 0.37, -- [kg/s] Fuel consumption parameter
        cefor                 = 0.37, -- [kg/s] WEP fuel consumption parameter

        -- Thrust Table (Mach vs Available Thrust Pmax/Pfor in Newtons)
        table_data = {
            --      M     Pmax (N)   
            [1]  = {0.00, 11579.2}, -- Static Takeoff Thrust
            [2]  = {0.08, 11010.6}, -- Takeoff Roll
            [3]  = {0.15, 10421.2}, -- Climb Accel
            [4]  = {0.24, 9703.3}, -- Combat Climb
            [5]  = {0.34, 8973.9}, -- Fast Cruise
            [6]  = {0.44, 8255.9}, -- Near Vne
            [7]  = {0.55, 7619.1}, -- High Speed Dive
            [8]  = {0.65, 7190.7}, -- Dive Compressibility
            [9]  = {0.75, 6912.8}, -- Transonic Buffeting
            [10] = {0.85, 5476.9}, -- Propeller Windmilling Limit
        }, -- end of engine table_data

        -- Cooling, Friction & Governor Dynamics
        dcx_eng               = 0.022, -- Engine cooling and momentum intake drag
        Nu_0                  = 1.2, -- Propeller static thrust coefficient at V=0
        Nu_1                  = 0.88, -- Propeller advance ratio (J) decay coefficient
        Nu_2                  = 0.0010, -- Helical tip Mach shock loss coefficient
        -- SFM v2.6 2026-12-02: sustituye la calibracion AI-CAL anterior (recortes de potencia y Cx0). Ver claude/sfm-ia-auditoria-estilo-ed.md
        N_indic_0             = 628371, -- SFM v2.6 2026-12-02: P 1475 CV x 21,536 / 37.7 L (antes recorte de IA)
        N_fr_0                = 0.0442, -- SFM v2.6: ED x N/1023040
        N_fr_1                = 0.0123, -- SFM v2.6: ED x N/1023040
        P_oil                 = 495438, -- [Pa] Engine oil operating pressure
        k_oil                 = 0.00004, -- Oil viscosity shearing resistance
        k_piston              = 3000, -- IMEP piston velocity scaler
        k_reg                 = 0.0050, -- Constant-speed governor tracking gain
        prop_direction        = 1, -- Propeller rotation direction from Engine_Database
        Init_Mom              = 220, -- [N*m] Starter cranking torque
        D_prop                = 3.00, -- [m] Propeller disc tip-to-tip diameter
        MOI_prop              = 35.0, -- [kg*m^2] Propeller polar mass moment of inertia
        prop_pitch_min        = 21.0, -- [deg] Fine pitch limit for takeoff
        prop_pitch_max        = 54.0, -- [deg] Coarse pitch limit for dive/cruise
        prop_pitch_feather    = 85.0, -- [deg] Feathered streamlined pitch angle
        prop_blades_count     = 3, -- Propeller blade count

    }, -- end of engine
}, -- end of SFM_Data

-- ============================================================================================================
    -- NAKAJIMA Ki-44-II SHOKI ("TOJO") - CANONICAL DAMAGE MODEL (34 COLLISION SHELLS + 33 INNARDS)
    -- Matched strictly to user's Blender Outliner: CANOPY, XFuelTank0/2/3, XGun-101..104, XAmmoBox-101..104
    -- Crash-proof configuration: args = {-1} on all collision cells (zero missing debris assertions)
    -- ============================================================================================================

Damage = verbose_to_dmg_properties({
    -- NOSE & ENGINE
    ["NOSE_BOTTOM"] = {
        critical_damage = 3.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 1.8, skin = "Aluminum", thickness = 0.0010, spar = "Truss"},
        children = {"ENGINE"},
        radiator = {critical_damage = 1.2, volume = 0.25},
        innards = {
            { id = "XEng0OilRadiator0", skin = "Steel", wall = 0.003 },
        },
    },
    ["NOSE_LEFT_SIDE"] = {
        critical_damage = 3.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 1.6, skin = "Aluminum", thickness = 0.0010},
        innards = {
            { id = "XGun-100",     skin = "Steel",    wall = 0.008 },
            { id = "XAmmoBox-100", skin = "Aluminum", wall = 0.002 },
        },
    },
    ["NOSE_RIGHT_SIDE"] = {
        critical_damage = 3.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 1.6, skin = "Aluminum", thickness = 0.0010},
        innards = {
            { id = "XGun-101",     skin = "Steel",    wall = 0.008 },
            { id = "XAmmoBox-101", skin = "Aluminum", wall = 0.002 },
        },
    },
    ["ENGINE"] = {
        critical_damage = 7.5,
        args = {-1},
        damage_boundary = 0.10,
        droppable = false,
        refractory = false,
        construction = {durability = 3.8, skin = "CastIron", thickness = 0.012, spar = "Rod"},
        children = {"ROTOR"},
        failures = {
            { "ENG0_OIL_RADIATOR_0_PIERCED", 0.60 },
            { "ENG0_OIL_HOSE_0_LEAK",        0.40 },
            { "ENG0_JAMMED",                 0.15 },
        },
        innards = {
            { id = "XEng0Case",         skin = "CastIron", wall = 0.025 },
            { id = "XEng0OilTank0",     skin = "Aluminum", wall = 0.004 },
            { id = "XEng0Supercharger", skin = "Steel",    wall = 0.006 },
        },
    },
    ["ROTOR"] = {
        critical_damage = 2.0,
        args = {-1},
        droppable = false,
        construction = {durability = 1.5, skin = "Steel", thickness = 0.0035, spar = "Rod"},
    },

    -- COCKPIT & FUSELAGE
    ["COCKPIT"] = {
        critical_damage = 4.0,
        args = {-1},
        damage_boundary = 0.25,
        droppable = false,
        construction = {durability = 2.2, skin = "Glass", thickness = 0.0035, spar = "Truss"},
        innards = {
            { id = "XCrew0" },
            { id = "XCrew0H" },
            { id = "XCtrlCrew0Stick", skin = "Steel", wall = 0.025 },
            { id = "XArmor00",        skin = "Steel", wall = 0.013 },
            { id = "XArmor01",        skin = "Glass", wall = 0.038 },
        },
    },
    ["FUSELAGE_LEFT_SIDE"] = {
        critical_damage = 6.0,
        args = {-1},
        damage_boundary = 0.22,
        droppable = false,
        construction = {durability = 2.8, skin = "Aluminum", thickness = 0.0012, spar = "Truss"},
        children = {"NOSE_LEFT_SIDE", "COCKPIT", "WING_L_IN", "TAIL_LEFT_SIDE"},
        fuel_tank = {critical_damage = 2.2, volume = 210.0, integrity_loss_rate = 0.40},
        failures = {
            { "FUEL_TANK_00_MINOR_LEAK",  0.35 },
            { "FUEL_TANK_00_MEDIUM_LEAK", 0.20 },
            { "FUEL_TANK_00_MAJOR_LEAK",  0.10 },
            { "FUEL_TANK_00_FIRE",        0.18 },
            { "FUEL_TANK_00_EXPLODED",    0.04 },
        },
        innards = {
            { id = "XArmor02",          skin = "Steel",  wall = 0.008 },
            { id = "XFuelTank0",        skin = "Rubber", wall = 0.030, lining = "FoamFilledRubber", plenum = 0.65 },
            { id = "XCtrlLineElevator", skin = "Steel",  wall = 0.002, plenum = 0.001 },
            { id = "XCtrlLineRudder",   skin = "Steel",  wall = 0.002, plenum = 0.001 },
        },
    },
    ["FUSELAGE_RIGHT_SIDE"] = {
        critical_damage = 6.0,
        args = {-1},
        damage_boundary = 0.22,
        droppable = false,
        construction = {durability = 2.8, skin = "Aluminum", thickness = 0.0012, spar = "Truss"},
        children = {"NOSE_RIGHT_SIDE", "WING_R_IN", "TAIL_RIGHT_SIDE"},
    },
    ["FUSELAGE_BOTTOM"] = {
        critical_damage = 6.5,
        args = {-1},
        damage_boundary = 0.25,
        droppable = false,
        construction = {durability = 3.0, skin = "Aluminum", thickness = 0.0014, spar = "Truss"},
        children = {"NOSE_BOTTOM"},
    },

    -- PORT WING
    ["WING_L_IN"] = {
        critical_damage = 7.5,
        args = {-1},
        damage_boundary = 0.15,
        droppable = false,
        construction = {durability = 3.2, skin = "Aluminum", thickness = 0.0012, spar = "FlangeBeam"},
        children = {"WING_L_CENTER", "FLAP_L", "WHEEL_L"},
        fuel_tank = {critical_damage = 2.0, volume = 150.0, integrity_loss_rate = 0.45},
        failures = {
            { "FUEL_TANK_01_MINOR_LEAK",  0.35 },
            { "FUEL_TANK_01_MEDIUM_LEAK", 0.20 },
            { "FUEL_TANK_01_MAJOR_LEAK",  0.10 },
            { "FUEL_TANK_01_FIRE",        0.18 },
            { "FUEL_TANK_01_EXPLODED",    0.04 },
        },
        innards = {
            { count = 2, durability = 1.25, id = "XSparWLHIn", plenum = 0.22, skin = "Aluminum", wall = 0.010 },
            { id = "XFuelTank1", skin = "Rubber", wall = 0.025, lining = "FoamFilledRubber", plenum = 0.65 },
        },
    },
    ["WING_L_CENTER"] = {
        critical_damage = 5.5,
        args = {-1},
        damage_boundary = 0.15,
        droppable = false,
        construction = {durability = 2.6, skin = "Aluminum", thickness = 0.0010, spar = "FlangeBeam"},
        children = {"WING_L_OUT"},
        innards = {
            { count = 2, durability = 1.05, id = "XSparWLHMid", plenum = 0.20, skin = "Aluminum", wall = 0.008 },
            { id = "XGun-102",     skin = "Steel",    wall = 0.008 },
            { id = "XAmmoBox-102", skin = "Aluminum", wall = 0.002 },
        },
    },
    ["WING_L_OUT"] = {
        critical_damage = 4.0,
        args = {-1},
        damage_boundary = 0.15,
        droppable = false,
        construction = {durability = 2.0, skin = "Aluminum", thickness = 0.0008, spar = "FlangeBeam"},
        children = {"AILERON_L"},
        innards = {
            { count = 2, durability = 0.85, id = "XSparWLHOut", plenum = 0.16, skin = "Aluminum", wall = 0.006 },
        },
    },
    ["AILERON_L"] = {
        critical_damage = 1.6,
        args = {-1},
        damage_boundary = 0.50,
        droppable = false,
        construction = {durability = 0.8, skin = "Fabric", thickness = 0.0005, spar = "Truss"},
    },
    ["FLAP_L"] = {
        critical_damage = 2.2,
        args = {-1},
        damage_boundary = 0.50,
        droppable = false,
        construction = {durability = 1.2, skin = "Aluminum", thickness = 0.0010},
    },

    -- STARBOARD WING
    ["WING_R_IN"] = {
        critical_damage = 7.5,
        args = {-1},
        damage_boundary = 0.15,
        droppable = false,
        construction = {durability = 3.2, skin = "Aluminum", thickness = 0.0012, spar = "FlangeBeam"},
        children = {"WING_R_CENTER", "FLAP_R", "WHEEL_R"},
        fuel_tank = {critical_damage = 2.0, volume = 150.0, integrity_loss_rate = 0.45},
        failures = {
            { "FUEL_TANK_02_MINOR_LEAK",  0.35 },
            { "FUEL_TANK_02_MEDIUM_LEAK", 0.20 },
            { "FUEL_TANK_02_MAJOR_LEAK",  0.10 },
            { "FUEL_TANK_02_FIRE",        0.18 },
            { "FUEL_TANK_02_EXPLODED",    0.04 },
        },
        innards = {
            { count = 2, durability = 1.25, id = "XSparWRHIn", plenum = 0.22, skin = "Aluminum", wall = 0.010 },
            { id = "XFuelTank2", skin = "Rubber", wall = 0.025, lining = "FoamFilledRubber", plenum = 0.65 },
        },
    },
    ["WING_R_CENTER"] = {
        critical_damage = 5.5,
        args = {-1},
        damage_boundary = 0.15,
        droppable = false,
        construction = {durability = 2.6, skin = "Aluminum", thickness = 0.0010, spar = "FlangeBeam"},
        children = {"WING_R_OUT"},
        innards = {
            { count = 2, durability = 1.05, id = "XSparWRHMid", plenum = 0.20, skin = "Aluminum", wall = 0.008 },
            { id = "XGun-103",     skin = "Steel",    wall = 0.008 },
            { id = "XAmmoBox-103", skin = "Aluminum", wall = 0.002 },
        },
    },
    ["WING_R_OUT"] = {
        critical_damage = 4.0,
        args = {-1},
        damage_boundary = 0.15,
        droppable = false,
        construction = {durability = 2.0, skin = "Aluminum", thickness = 0.0008, spar = "FlangeBeam"},
        children = {"AILERON_R"},
        innards = {
            { count = 2, durability = 0.85, id = "XSparWRHOut", plenum = 0.16, skin = "Aluminum", wall = 0.006 },
        },
    },
    ["AILERON_R"] = {
        critical_damage = 1.6,
        args = {-1},
        damage_boundary = 0.50,
        droppable = false,
        construction = {durability = 0.8, skin = "Fabric", thickness = 0.0005, spar = "Truss"},
    },
    ["FLAP_R"] = {
        critical_damage = 2.2,
        args = {-1},
        damage_boundary = 0.50,
        droppable = false,
        construction = {durability = 1.2, skin = "Aluminum", thickness = 0.0010},
    },

    -- EMPENNAGE & TAIL
    ["TAIL_LEFT_SIDE"] = {
        critical_damage = 4.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 2.0, skin = "Aluminum", thickness = 0.0010},
        children = {"TAIL"},
    },
    ["TAIL_RIGHT_SIDE"] = {
        critical_damage = 4.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 2.0, skin = "Aluminum", thickness = 0.0010},
    },
    ["TAIL"] = {
        critical_damage = 5.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 2.4, skin = "Aluminum", thickness = 0.0010, spar = "Truss"},
        children = {"FIN_L_BOTTOM", "STABILIZER_L_IN", "STABILIZER_R_IN", "WHEEL_REAR"},
    },
    ["FIN_L_BOTTOM"] = {
        critical_damage = 3.2,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 1.6, skin = "Aluminum", thickness = 0.0008, spar = "FlangeBeam"},
        children = {"FIN_L_TOP"},
        innards = {
            { id = "XSparKeelIn", plenum = 0.20, skin = "Aluminum", wall = 0.005 },
        },
    },
    ["FIN_L_TOP"] = {
        critical_damage = 2.2,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 1.2, skin = "Aluminum", thickness = 0.0008, spar = "FlangeBeam"},
        children = {"RUDDER"},
        innards = {
            { id = "XSparKeelOut", plenum = 0.20, skin = "Aluminum", wall = 0.004 },
        },
    },
    ["RUDDER"] = {
        critical_damage = 1.5,
        args = {-1},
        damage_boundary = 0.50,
        droppable = false,
        construction = {durability = 0.7, skin = "Fabric", thickness = 0.0005, spar = "Truss"},
    },
    ["STABILIZER_L_IN"] = {
        critical_damage = 3.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 1.6, skin = "Aluminum", thickness = 0.0008, spar = "FlangeBeam"},
        children = {"STABILIZER_L_OUT", "ELEVATOR_L"},
        innards = {
            { id = "XSparStabLHIn", skin = "Aluminum", wall = 0.004 },
        },
    },
    ["STABILIZER_L_OUT"] = {
        critical_damage = 2.2,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 1.2, skin = "Aluminum", thickness = 0.0008, spar = "FlangeBeam"},
    },
    ["ELEVATOR_L"] = {
        critical_damage = 1.5,
        args = {-1},
        damage_boundary = 0.50,
        droppable = false,
        construction = {durability = 0.7, skin = "Fabric", thickness = 0.0005, spar = "Truss"},
    },
    ["STABILIZER_R_IN"] = {
        critical_damage = 3.0,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 1.6, skin = "Aluminum", thickness = 0.0008, spar = "FlangeBeam"},
        children = {"STABILIZER_R_OUT", "ELEVATOR_R"},
        innards = {
            { id = "XSparStabRHIn", skin = "Aluminum", wall = 0.004 },
        },
    },
    ["STABILIZER_R_OUT"] = {
        critical_damage = 2.2,
        args = {-1},
        damage_boundary = 0.20,
        droppable = false,
        construction = {durability = 1.2, skin = "Aluminum", thickness = 0.0008, spar = "FlangeBeam"},
    },
    ["ELEVATOR_R"] = {
        critical_damage = 1.5,
        args = {-1},
        damage_boundary = 0.50,
        droppable = false,
        construction = {durability = 0.7, skin = "Fabric", thickness = 0.0005, spar = "Truss"},
    },

    -- LANDING GEAR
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
        critical_damage = 1.8,
        args = {-1},
        damage_boundary = 1.0,
        droppable = false,
        refractory = true,
        construction = {durability = 1.4, skin = "Steel", thickness = 0.0030, spar = "Rod"},
    },
}),

DamageParts = {},
    ------------------------------------------------------------------------------------------------------------
    -- LIGHTING
    ------------------------------------------------------------------------------------------------------------
    lights_data = {
        typename = "collection",
        lights = {
            [1] = { typename = "collection", lights = {} },
            [2] = {
                typename = "collection",
                lights = {
                    { typename = "spotlight", connector = "MAIN_SPOT_PTR_02", argument = 209, dir_correction = {elevation = math.rad(-1)} },
                    { typename = "spotlight", connector = "MAIN_SPOT_PTR_01", argument = 208, dir_correction = {elevation = math.rad(3)} },
                }
            },
            [3] = {
                typename = "collection",
                lights = {
                    { typename = "omnilight", connector = "BANO_1", color = {0.99, 0.11, 0.3}, pos_correction = {0, 0, -0.2}, argument = 190 },
                    { typename = "omnilight", connector = "BANO_2", color = {0, 0.894, 0.6}, pos_correction = {0, 0, 0.2}, argument = 191 },
                    { typename = "omnilight", connector = "BANO_0", color = {1.0, 1.0, 1.0}, pos_correction = {0, 0, 0.0}, argument = 192 },
                }
            },
            [4] = { typename = "collection", lights = {} },
            [5] = { typename = "collection", lights = {} },
        }
    },
}

add_aircraft(ki_44_hei)