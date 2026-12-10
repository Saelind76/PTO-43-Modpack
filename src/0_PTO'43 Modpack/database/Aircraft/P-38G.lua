-- ============================================================================================================
-- DCS WORLD COMPLETE AIRCRAFT DEFINITION & SFM SPECIFICATION (Master Suite v2.6)
-- GENERATED FOR: P-38G Lightning
-- THEATER & PROVENANCE: Pacific Theater (PTO) | United States (USAAF) (1943)
-- INSTALLED ENGINE POWERTRAIN: Allison V-1710-85 (Twin Counter-Rotating)
-- 2026-12-06: pasado de J a G. Celula, pesos y velocidades de la fila PTO-06 de la Master Suite v2.7;
-- motor con la potencia del V-1710-85 pero conservando hMaxEng 7.6 km y helice 3,50 m (el turbo del P-38).
-- ARCHITECTURE: Canonical SFM Standard
-- ============================================================================================================

-- -----------------------------------------------------------------------------
-- WEAPON MOUNT DEFINITIONS (USAAF PTO Nose Armament)
-- -----------------------------------------------------------------------------

-- 1. Centerline Hispano M2 20mm Cannon (150 rounds)
function PTO_P38J_Hispano_M2_20(tbl)
    tbl.category = CAT_GUN_MOUNT
    tbl.name     = tbl.name or "PTO_P38J_Hispano_M2_20"
    tbl.supply   = {
        shells = {
            "Hispano_Mk_II_20x80AP",
            "Hispano_Mk_II_20x80HE",
        },
        mixes = {{1, 2, 2}},
        count = tbl.count or 150,
    }
    tbl.gun = {
        max_burst_length = 60,
        rates            = {650},
        recoil_coeff     = 0.9,
        barrels_count    = 1,
    }
    tbl.ejector_pos             = tbl.ejector_pos or {0.0, -0.4, 0.0}
    tbl.ejector_dir             = tbl.ejector_dir or {0, -1, 0}
    tbl.effect_arg_number       = tbl.effect_arg_number or 436
    tbl.supply_position         = tbl.supply_position or {0, 0, 0}
    tbl.aft_gun_mount           = false
    tbl.effective_fire_distance = 1000
    tbl.drop_cartridge          = 204
    tbl.muzzle_pos              = tbl.muzzle_pos or {0, 0, 0}
    tbl.azimuth_initial         = tbl.azimuth_initial or 0
    tbl.elevation_initial       = tbl.elevation_initial or 0.2

    return declare_weapon(tbl)
end

-- 2. Nose Browning M2 .50 cal (Nose-mounted, free-firing / unsynchronized)
function PTO_P38J_Browning_M2_Nose(tbl)
    tbl.category = CAT_GUN_MOUNT
    tbl.name     = tbl.name or "PTO_P38J_Browning_M2_Nose"
    tbl.supply   = {
        shells = {
            "50Browning_AP_M2",
            "50Browning_API_M8",
            "50Browning_T_M1",
        },
        mixes = {{1, 2, 1, 3}},
        count = tbl.count or 500,
    }
    tbl.gun = {
        max_burst_length = 80,
        rates            = {850},
        recoil_coeff     = 0.75,
        barrels_count    = 1,
    }
    tbl.ejector_pos             = tbl.ejector_pos or {0.0, -0.3, 0.0}
    tbl.ejector_dir             = tbl.ejector_dir or {0, -1, 0}
    tbl.effect_arg_number       = tbl.effect_arg_number or 435
    tbl.supply_position         = tbl.supply_position or {0, 0, 0}
    tbl.aft_gun_mount           = false
    tbl.effective_fire_distance = 900
    tbl.drop_cartridge          = 204
    tbl.muzzle_pos              = tbl.muzzle_pos or {0, 0, 0}
    tbl.azimuth_initial         = tbl.azimuth_initial or 0
    tbl.elevation_initial       = tbl.elevation_initial or 0.2

    return declare_weapon(tbl)
end

-- -----------------------------------------------------------------------------
-- MAIN AIRCRAFT TABLE DEFINITION
-- -----------------------------------------------------------------------------
P_38G = {
    Name                = 'P-38G',
    DisplayName         = _('[PTO43] Lockheed P-38G Lightning'),
    Picture             = current_mod_path .. '/Textures/ImagesGUI/P-38G.png',
    Rate                = 40,
    Shape               = "P-38L",
    XRayShape           = "P38_XRay",
    propellorShapeName  = "p38_blade.FBX",
    propellorShapeType  = "3ARG_PROC_BLUR",

    shape_table_data = {
        {
            file        = 'P-38L',
            life        = 20,
            vis         = 3,
            desrt       = 'p51-oblomoki',
            fire        = {300, 2},
            username    = 'P-38J',
            index       = WSTYPE_PLACEHOLDER,
            classname   = "lLandPlane",
            positioning = "BYNORMAL",
            drawonmap   = true,
        },
        {
            name = "p51-oblomoki",
            file = "p51-oblomoki",
            fire = {240, 2},
        },
    },

    mapclasskey = "P0091000025",
    attribute   = {wsType_Air, wsType_Airplane, wsType_Fighter, WSTYPE_PLACEHOLDER, "Battleplanes"},
    Categories  = {"{78EFB7A2-FD52-4b57-A6A6-3BF0E1D6555F}", "Interceptor"},

    -- 3D-ALIGNED TRICYCLE LANDING GEAR (from P-38L.blend wheel/strut measurements)
    nose_gear_pos                            = {2.364, -2.077, 0.000},
    nose_gear_amortizer_direct_stroke        = 0.0,
    nose_gear_amortizer_reversal_stroke      = -0.29,
    nose_gear_amortizer_normal_weight_stroke = -0.18,
    nose_gear_wheel_diameter                 = 0.673,

    main_gear_pos                            = {-0.658, -1.765, 2.502},
    main_gear_amortizer_direct_stroke        = 0.0,
    main_gear_amortizer_reversal_stroke      = -0.29,
    main_gear_amortizer_normal_weight_stroke = -0.06,
    main_gear_wheel_diameter                 = 0.883,

    -- ------------------------------------------------------------------------------------------------------------
    -- 1. PRIMARY GENERAL & AI PARAMETERS (Master Suite v2.6 - P-38J Lightning)
    -- ------------------------------------------------------------------------------------------------------------
    M_empty                  = 5534, -- [kg] Operational empty weight
    M_nominal                = 7620, -- [kg] Standard combat flight weight
    M_max                    = 8980, -- [kg] Maximum permissible takeoff weight (MTOW)
    M_fuel_max               = 1150, -- [kg] Full internal fuel capacity mass
    wing_area                = 30.43, -- [m^2] Reference wing gross planform area
    wing_span                = 15.85, -- [m] Tip-to-tip wingspan
    wing_type                = 0, -- [enum] 0 = Straight / Trapezoidal wing
    length                   = 11.53, -- [m] Overall fuselage length
    height                   = 4.38, -- [m] Ground parked height

    -- Flight Test & AI Operational Airspeeds (TAS / CAS)
    V_max_sea_level          = 250.0, -- [m/s] v2.6: AI speed cap kept high (real Vmax SL = 141.7 m/s)
    V_max_h                  = 212.0, -- [m/s] v2.6: AI speed cap kept high (real Vmax at altitude = 179.2 m/s)
    V_max_altitude           = 212.0, -- [m/s] Backward compatibility alias for V_max_h
    V_opt                    = 92.1, -- [m/s] Optimal cruise speed (0.65 * V_max_sea_level)
    V_take_off               = 63.0, -- [m/s] Takeoff rotation airspeed
    V_land                   = 68.3, -- [m/s] Landing approach airspeed
    Vy_max                   = 18.2, -- [m/s] Initial sea-level rate of climb
    H_max                    = 11800, -- [m] Service ceiling
    Mach_max                 = 0.69, -- Maximum permissible dive Mach limit

    -- Static Thrust Ratings for AI & Catapult Calculation (Froude Momentum T0 in kgf)
    thrust_sum_max           = 2007, -- [kgf] Maximum military static thrust
    thrust_sum_ab            = 2007, -- [kgf] Identical to thrust_sum_max (no afterburner)

    CAS_min                  = 47.3, -- [m/s] Minimum safe calibrated airspeed
    Ny_min                   = -2.5, -- Minimum allowable G factor
    Ny_max                   = 5.2, -- Maximum structural G limit for AI
    Ny_max_e                 = 7.0, -- Emergency structural G limit
    wing_root_chord          = 2.65, -- [m] Theoretical centerline/root chord
    wing_tip_chord           = 1.15, -- [m] Tip chord
    wing_sweep               = 5.6, -- [deg] Quarter-chord sweep angle
    tand_gear_max            = 0.577, -- Gear suspension deflection parameter

    average_fuel_consumption = 0.085,
    has_afteburner           = false,
    has_speedbrake           = false,
    has_differential_stabilizer = false,
    radar_can_see_ground     = false,
    AOA_take_off             = 0.13,
    stores_number            = 2,
    bank_angle_max           = 70,
    tanker_type              = 0,
    flaps_maneuver           = 0.5,
    range                    = 2100,
    RCS                      = 3.5,
    detection_range_max      = 0,
    IR_emission_coeff        = 0.22,
    IR_emission_coeff_ab     = 0,
    wing_tip_pos             = {-0.950, 0.560, 7.895},
    brakeshute_name          = 0,
    is_tanker                = false,
    air_refuel_receptacle_pos= {0, 0, 0},

    -- Twin Allison V-1710-99 counter-rotating engines
    engines_count            = 2,
    engines_nozzles = {
        [1] = {
            pos                 = {-1.00, 0.45, -2.404},
            elevation           = math.rad(5.0),
            azimuth             = math.rad(0.0),
            diameter            = 0.18,
            exhaust_length_ab   = 0.35,
            exhaust_length_ab_K = 0.40,
            smokiness_level     = 0.05,
            engine_number       = 1,
        },
        [2] = {
            pos                 = {-1.00, 0.45,  2.404},
            elevation           = math.rad(5.0),
            azimuth             = math.rad(0.0),
            diameter            = 0.18,
            exhaust_length_ab   = 0.35,
            exhaust_length_ab_K = 0.40,
            smokiness_level     = 0.05,
            engine_number       = 2,
        },
    },

    mechanimations = {
        Door0 = {
            {Transition = {"Close", "Open"}, Sequence = {{C = {{"Arg", 38, "to", 1.0, "in", 3.0}}}}, Flags = {"Reversible"}},
            {Transition = {"Open", "Close"}, Sequence = {{C = {{"Arg", 38, "to", 0.0, "in", 3.0}}}}, Flags = {"Reversible", "StepsBackwards"}},
            {Transition = {"Any", "Bailout"}, Sequence = {{C = {{"TearCanopy", 0}}}}},
            {Transition = {"Any", "Ditch"}, Sequence = {{C = {{"Arg", 38, "to", 1.0, "in", 1.0}}}}, Flags = {"Reversible"}},
        },
    },

    crew_size = 1,
    crew_members = {
        [1] = {
            pilot_name          = "pilot_p51",
            ejection_seat_name  = 0,
            drop_canopy_name    = "SpitfireIXc_fonar",
            drop_parachute_name = "pilot_p51_parachute",
            pos                 = {0.00, 0.55, 0.00},
            canopy_pos          = {0, 0, 0},
            canopy_arg          = 38,
        },
    },

    LandRWCategories = {
        [1] = { Name = "Runway" },
        [2] = { Name = "GrassRunway" },
    },
    TakeOffRWCategories = {
        [1] = { Name = "Runway" },
        [2] = { Name = "GrassRunway" },
    },

    fires_pos = {
        [1]  = {-2.0, -1.0,  0.5},
        [2]  = {-1.0,  0.0, -2.404},
        [3]  = {-1.0,  0.0,  2.404},
        [4]  = { 0.2,  0.1, -1.3},
        [5]  = { 0.2,  0.1,  1.3},
        [6]  = { 0.5,  0.0, -2.404},
        [7]  = { 0.5,  0.0,  2.404},
        [8]  = {-1.0, -0.4,  0.0},
        [9]  = {-3.5, -0.2, -2.404},
        [10] = {-3.5, -0.2,  2.404},
        [11] = {-1.0, -0.5,  0.0},
    },

    SingleChargeTotal   = 0,
    CMDS_Incrementation = 0,
    ChaffDefault        = 0,
    ChaffChargeSize     = 0,
    FlareDefault        = 0,
    FlareChargeSize     = 0,
    CMDS_Edit           = false,
    CanopyGeometry = {
        azimuth   = {-160.0, 160.0},
        elevation = {-50.0, 90.0},
    },
    Sensors = {},
    HumanRadio = {
        frequency    = 124.0,
        editable     = true,
        minFrequency = 100.0,
        maxFrequency = 156.0,
        modulation   = MODULATION_AM,
    },

    -- HISTORICAL NOSE CONCENTRATED ARMAMENT (1x 20mm Hispano + 4x .50 cal Browning M2)
    Guns = {
        PTO_P38J_Hispano_M2_20({
            muzzle_pos_connector  = "Gun_point_1",
            muzzle_pos            = {3.610, 0.195, 0.000},
            ejector_pos_connector = "ejector_1",
            ejector_pos           = {2.600, -0.580, 0.000},
            effect_arg_number     = 436,
            count                 = 150,
            azimuth_initial       = 0,
            elevation_initial     = 0.2,
            supply_position       = {2.600, -0.200, 0.000},
        }),
        PTO_P38J_Browning_M2_Nose({
            muzzle_pos_connector  = "Gun_point_2",
            muzzle_pos            = {3.420, 0.155, -0.220},
            ejector_pos_connector = "ejector_2",
            ejector_pos           = {2.550, -0.580, -0.200},
            effect_arg_number     = 435,
            count                 = 500,
            azimuth_initial       = 0,
            elevation_initial     = 0.2,
            supply_position       = {2.550, -0.200, -0.200},
        }),
        PTO_P38J_Browning_M2_Nose({
            muzzle_pos_connector  = "Gun_point_3",
            muzzle_pos            = {3.420, 0.155,  0.220},
            ejector_pos_connector = "ejector_3",
            ejector_pos           = {2.550, -0.580,  0.200},
            effect_arg_number     = 350,
            count                 = 500,
            azimuth_initial       = 0,
            elevation_initial     = 0.2,
            supply_position       = {2.550, -0.200,  0.200},
        }),
        PTO_P38J_Browning_M2_Nose({
            muzzle_pos_connector  = "Gun_point_4",
            muzzle_pos            = {3.360, 0.045, -0.130},
            ejector_pos_connector = "ejector_2",
            ejector_pos           = {2.550, -0.580, -0.200},
            effect_arg_number     = 433,
            count                 = 500,
            azimuth_initial       = 0,
            elevation_initial     = 0.2,
            supply_position       = {2.550, -0.200, -0.130},
        }),
        PTO_P38J_Browning_M2_Nose({
            muzzle_pos_connector  = "Gun_point_5",
            muzzle_pos            = {3.360, 0.045,  0.130},
            ejector_pos_connector = "ejector_3",
            ejector_pos           = {2.550, -0.580,  0.200},
            effect_arg_number     = 432,
            count                 = 500,
            azimuth_initial       = 0,
            elevation_initial     = 0.2,
            supply_position       = {2.550, -0.200,  0.130},
        }),
    },

    -- HISTORICAL PTO PYLONS (US Drop Tanks & AN-M Bombs)
    Pylons = {
        pylon(1, 0, -0.350, -0.320, -1.260, {use_full_connector_position=true, connector = "PYLON_4", arg = 304, arg_value = -1.0},
        {
            { CLSID = "{AN-M64}" },
            { CLSID = "{AN_M57}" },
            { CLSID = "{DT75GAL}", arg = 311, arg_value = 0.5 },
        }),
        pylon(2, 0, -0.350, -0.320,  1.260, {use_full_connector_position=true, connector = "PYLON_5", arg = 305, arg_value = -1.0},
        {
            { CLSID = "{AN-M64}" },
            { CLSID = "{AN_M57}" },
            { CLSID = "{DT75GAL}", arg = 311, arg_value = 0.5 },
        }),
    },

    Tasks = {
        aircraft_task(CAP),
        aircraft_task(Escort),
        aircraft_task(FighterSweep),
        aircraft_task(GroundAttack),
        aircraft_task(CAS),
        aircraft_task(AntishipStrike),
        aircraft_task(Intercept),
    },
    DefaultTask = aircraft_task(CAP),

    -- ------------------------------------------------------------------------------------------------------------
    -- 2. STANDARD FLIGHT MODEL (SFM) AERODYNAMICS (SFM_Data.aerodynamics - Master Suite v2.6)
    -- ------------------------------------------------------------------------------------------------------------
    SFM_Data = {
        aerodynamics = {
            Cy0         = 0.1960, -- Zero-AoA 3D Wing Lift Coefficient
            Mzalfa      = 5.2000, -- Pitch moment stability derivative
            Mzalfadt    = 1.2220, -- Pitch rate damping factor
            kjx         = 0.9745, -- Roll inertia factor
            kjz         = 0.0007, -- Yaw directional stability factor
            Czbe        = -0.0181, -- Directional weathercock side force derivative

            cx_gear     = 0.0197, -- Landing gear parasite drag increment
            cx_flap     = 0.0371, -- Landing flaps parasite drag increment
            cy_flap     = 0.4726, -- Landing flaps maximum lift increment
            cx_brk      = 0.0000, -- Airbrake / dive flap parasite drag increment

            table_data = {
                --      M     Cx0      Cya      B       B4     Omxmax  Aldop  Cymax
                [1]  = {0.00, 0.03182, 0.078, 0.05678, 0.30468, 0.042, 9.81, 0.990},
                [2]  = {0.08, 0.03182, 0.078, 0.05714, 0.21328, 0.293, 12.10, 1.162},
                [3]  = {0.15, 0.03107, 0.078, 0.05808, 0.18281, 0.627, 13.59, 1.267},
                [4]  = {0.24, 0.03020, 0.078, 0.06025, 0.10664, 0.919, 14.54, 1.320},
                [5]  = {0.34, 0.02942, 0.078, 0.06420, 0.07922, 1.045, 14.73, 1.294},
                [6]  = {0.44, 0.02893, 0.078, 0.07041, 0.06094, 0.857, 13.35, 1.122},
                [7]  = {0.55, 0.02893, 0.078, 0.08140, 0.12187, 0.645, 9.97, 0.858},
                [8]  = {0.65, 0.02928, 0.078, 0.09832, 0.30468, 0.431, 7.10, 0.634},
                [9]  = {0.75, 0.04374, 0.064, 0.12978, 1.21873, 0.230, 5.60, 0.422},
                [10] = {0.85, 0.12752, 0.043, 0.20460, 4.87490, 0.086, 4.54, 0.238},
            }, -- end of table_data
        }, -- end of aerodynamics

        -- --------------------------------------------------------------------------------------------------------
        -- 3. PISTON ENGINE & SUPERCHARGER SPECIFICATION (SFM_Data.engine, typeng = 2 - Allison V-1710-99)
        -- --------------------------------------------------------------------------------------------------------
        engine = {
            Nominal_RPM           = 3000.0,
            Nmg                   = 24.0,
            MinRUD                = 0,
            MaxRUD                = 1,
            MaksRUD               = 1.00,
            ForsRUD               = 1.00,
            typeng                = 2,
            type                  = "Piston",
            Startup_Prework       = 12,
            Startup_RPMs          = { {0, 0}, {1, 66}, {4.6, 66}, {5, 300}, {5.5, 450}, {7, 500}, {9, 800}, {12, 900} },
            Startup_Ignition_Time = 7,
            Shutdown_Duration     = 6.8,
            cylinder_firing_order = {1, 6, 5, 2, 3, 4, 6, 1, 2, 5, 4, 4},

            Displ                 = 28.00,
            Stroke                = 0.152,
            V_pist_0              = 15.20,
            k_Eps                 = 6.65,
            k_gearbox             = 2.00,

            hMaxEng               = 7.6,
            k_boost               = 1.45,
            k_cfug                = 0.0015,
            k_vel                 = 0.016,
            k_adiab_1             = 0.0379,
            k_adiab_2             = 0.0379,
            k_after_cool          = 0.350,
            MAX_Manifold_P_1      = 135000,
            MAX_Manifold_P_2      = 182865,
            MAX_Manifold_P_3      = 182865,

            dpdh_m                = 1800,
            dpdh_f                = 1800,
            cemax                 = 0.37,
            cefor                 = 0.37,

            table_data = {
                --      M     Pmax (N)
                [1]  = {0.00, 10443.5},
                [2]  = {0.08, 9930.7},
                [3]  = {0.15, 9399.1},
                [4]  = {0.24, 8751.6},
                [5]  = {0.34, 8093.7},
                [6]  = {0.44, 7446.2},
                [7]  = {0.55, 6871.8},
                [8]  = {0.65, 6485.4},
                [9]  = {0.75, 6234.7},
                [10] = {0.85, 4939.8},
            }, -- end of engine table_data

            dcx_eng               = 0.017,
            Nu_0                  = 1.20,
            Nu_1                  = 0.88,
            Nu_2                  = 0.0010,
            N_indic_0             = 960000, -- 2026-12-06: V-1710-85 del G. OJO: el J traia 807600 cuando su
                                            -- propio motor (-99) da 1050000 en la hoja: otro recorte de los v2.51.
            N_fr_0                = 0.0676,
            N_fr_1                = 0.0188,
            P_oil                 = 495438,
            k_oil                 = 0.00004,
            k_piston              = 3000,
            k_reg                 = 0.0050,
            prop_direction        = 1,
            Init_Mom              = 220,
            D_prop                = 3.50,
            MOI_prop              = 44.0,
            prop_pitch_min        = 23.0,
            prop_pitch_max        = 65.0,
            prop_pitch_feather    = 85.0,
            prop_blades_count     = 3,
        }, -- end of engine
    }, -- end of SFM_Data

    -- --------------------------------------------------------------------------------------------------------
    -- 4. COLLISION & X-RAY DAMAGE MODEL (Matched 1:1 to p38_collision.edm & P38_XRay.edm)
    -- Engine 0 = Port (+Y Blender), Engine 1 = Starboard (-Y Blender)
    -- Fuel Tanks: 1/3 Port Wing In/Center, 2/4 Starboard Wing In/Center
    -- --------------------------------------------------------------------------------------------------------
    Damage = verbose_to_dmg_properties({
        -- =====================================================================
        -- 1. CENTRAL POD: NOSE ARMAMENT BAY (20mm Hispano M2 + 4x .50 AN/M2)
        -- =====================================================================
        ["NOSE_CENTER"] = {
            critical_damage = 4.5,
            args = {-1},
            damage_boundary = 0.18,
            droppable = false,
            construction = { durability = 2.2, skin = "Aluminum", thickness = 0.0014, spar = "Truss" },
            innards = {
                { id = "XGun-100",     skin = "Steel",    wall = 0.012 }, -- 20mm Hispano M2 centerline cannon
                { id = "XAmmoBox-100", skin = "Steel",    wall = 0.004 }, -- 20mm 150-rd drum magazine
                { id = "XGun-101",     skin = "Steel",    wall = 0.008 }, -- Port upper .50 cal AN/M2
                { id = "XGun-102",     skin = "Steel",    wall = 0.008 }, -- Starboard upper .50 cal AN/M2
                { id = "XGun-103",     skin = "Steel",    wall = 0.008 }, -- Port lower .50 cal AN/M2
                { id = "XGun-104",     skin = "Steel",    wall = 0.008 }, -- Starboard lower .50 cal AN/M2
                { id = "XArmor02",     skin = "Steel",    wall = 0.016 }, -- Nose armament bay steel bulkhead armor
            },
        },
        ["NOSE_LEFT_SIDE"] = {
            critical_damage = 3.8,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = { durability = 1.9, skin = "Aluminum", thickness = 0.0013 },
            innards = {
                { id = "XAmmoBox-101", skin = "Aluminum", wall = 0.003 }, -- Port .50 cal ammo cans
            },
        },
        ["NOSE_RIGHT_SIDE"] = {
            critical_damage = 3.8,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = { durability = 1.9, skin = "Aluminum", thickness = 0.0013 },
            innards = {
                { id = "XAmmoBox-102", skin = "Aluminum", wall = 0.003 }, -- Starboard .50 cal ammo cans
            },
        },
        ["NOSE_BOTTOM"] = {
            critical_damage = 3.6,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = { durability = 1.8, skin = "Aluminum", thickness = 0.0013, spar = "FlangeBeam" },
            children = {"WHEEL_F"},
            innards = {
                { id = "XUCShockC",    skin = "Steel",    wall = 0.006 }, -- Retracted nose gear oleo strut
            },
        },

        -- =====================================================================
        -- 2. CENTRAL POD: COCKPIT, CABIN & AFT NACELLE
        -- =====================================================================
        ["COCKPIT"] = {
            critical_damage = 4.6,
            args = {-1},
            damage_boundary = 0.22,
            droppable = false,
            construction = { durability = 2.4, skin = "Glass", thickness = 0.0035, spar = "Truss" },
            innards = {
                { id = "XCrew0" },                                        -- Seated USAAF pilot torso
                { id = "XCrew0H" },                                       -- Pilot head & helmet
                { id = "XCtrlCrew0Stick", skin = "Steel", wall = 0.024 }, -- P-38 control column & dual-grip yoke
                { id = "XArmor00",        skin = "Steel", wall = 0.016 }, -- Seat-back & headrest armor plate
                { id = "XArmor01",        skin = "Glass", wall = 0.038 }, -- Armored bullet-resistant windscreen
            },
        },
        ["CABIN_LEFT_SIDE"] = {
            critical_damage = 4.4,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = { durability = 2.3, skin = "Aluminum", thickness = 0.0014, spar = "FlangeBeam" },
            children = {"NOSE_LEFT_SIDE", "WING_L_IN"},
        },
        ["CABIN_RIGHT_SIDE"] = {
            critical_damage = 4.4,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = { durability = 2.3, skin = "Aluminum", thickness = 0.0014, spar = "FlangeBeam" },
            children = {"NOSE_RIGHT_SIDE", "WING_R_IN"},
        },
        ["CABIN_BOTTOM"] = {
            critical_damage = 4.6,
            args = {-1},
            damage_boundary = 0.18,
            droppable = false,
            construction = { durability = 2.5, skin = "Aluminum", thickness = 0.0015, spar = "FlangeBeam" },
            children = {"NOSE_CENTER", "NOSE_BOTTOM"},
        },
        ["FUSELAGE_LEFT_SIDE"] = {
            critical_damage = 4.2,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = { durability = 2.1, skin = "Aluminum", thickness = 0.0013, spar = "FlangeBeam" },
        },
        ["FUSELAGE_RIGHT_SIDE"] = {
            critical_damage = 4.2,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = { durability = 2.1, skin = "Aluminum", thickness = 0.0013, spar = "FlangeBeam" },
        },

        -- =====================================================================
        -- 3. PORT POWERPLANT & BOOM (#0: Allison V-1710-99 + GE B-2 Turbo)
        -- =====================================================================
        ["ENGINE_L"] = {
            critical_damage = 6.8,
            args = {-1},
            damage_boundary = 0.12,
            droppable = false,
            refractory = false,
            construction = { durability = 3.2, skin = "CastIron", thickness = 0.012, spar = "Rod" },
            children = {"ROTOR_L"},
            failures = {
                { "ENG0_OIL_HOSE_0_LEAK", 0.40 },
                { "ENG0_JAMMED",          0.16 },
            },
            innards = {
                { id = "XEng0Case",     skin = "CastIron", wall = 0.024 }, -- Port Allison V-1710-99 V-12 + reduction gearbox
                { id = "XEng0OilTank0", skin = "Aluminum", wall = 0.004 }, -- Port firewall oil tank
            },
        },
        ["ROTOR_L"] = {
            critical_damage = 2.0,
            args = {-1},
            droppable = false,
            construction = { durability = 1.4, skin = "Steel", thickness = 0.0040, spar = "Rod" },
        },
        ["MTG_L"] = {
            critical_damage = 5.4,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = { durability = 2.4, skin = "Aluminum", thickness = 0.0013, spar = "FlangeBeam" },
            children = {"ENGINE_L", "MTG_L_BOTTOM", "TAIL_LEFT_SIDE"},
            failures = {
                { "ENG0_WATER_RADIATOR_0_MEDIUM_LEAK", 0.55 },
                { "ENG0_GOVERNOR_FAILURE",             0.35 },
            },
            innards = {
                { id = "XEng0Supercharger",   skin = "Steel",    wall = 0.006 }, -- Port GE B-2 exhaust turbo-supercharger
                { id = "XEng0WaterRadiator0", skin = "Steel",    wall = 0.003 }, -- Port boom side-scoop glycol radiator
            },
        },
        ["MTG_L_BOTTOM"] = {
            critical_damage = 4.6,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = { durability = 2.2, skin = "Aluminum", thickness = 0.0013, spar = "FlangeBeam" },
            children = {"WHEEL_L"},
            radiator = { critical_damage = 1.2, volume = 0.34 },
            failures = {
                { "ENG0_OIL_RADIATOR_0_PIERCED", 0.55 },
            },
            innards = {
                { id = "XEng0OilRadiator0", skin = "Steel", wall = 0.003 }, -- Port chin oil/intercooler heat exchanger
                { id = "XUCShockLH",        skin = "Steel", wall = 0.006 }, -- Port retracted main gear oleo strut
            },
        },

        -- =====================================================================
        -- 4. STARBOARD POWERPLANT & BOOM (#1: Allison V-1710-99 + GE B-2 Turbo)
        -- =====================================================================
        ["ENGINE_R"] = {
            critical_damage = 6.8,
            args = {-1},
            damage_boundary = 0.12,
            droppable = false,
            refractory = false,
            construction = { durability = 3.2, skin = "CastIron", thickness = 0.012, spar = "Rod" },
            children = {"ROTOR_R"},
            failures = {
                { "ENG1_OIL_HOSE_0_LEAK", 0.40 },
                { "ENG1_JAMMED",          0.16 },
            },
            innards = {
                { id = "XEng1Case",     skin = "CastIron", wall = 0.024 }, -- Starboard Allison V-1710-99 V-12 + reduction gearbox
                { id = "XEng1OilTank0", skin = "Aluminum", wall = 0.004 }, -- Starboard firewall oil tank
            },
        },
        ["ROTOR_R"] = {
            critical_damage = 2.0,
            args = {-1},
            droppable = false,
            construction = { durability = 1.4, skin = "Steel", thickness = 0.0040, spar = "Rod" },
        },
        ["MTG_R"] = {
            critical_damage = 5.4,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = { durability = 2.4, skin = "Aluminum", thickness = 0.0013, spar = "FlangeBeam" },
            children = {"ENGINE_R", "MTG_R_BOTTOM", "TAIL_RIGHT_SIDE"},
            failures = {
                { "ENG1_WATER_RADIATOR_0_MEDIUM_LEAK", 0.55 },
                { "ENG1_GOVERNOR_FAILURE",             0.35 },
            },
            innards = {
                { id = "XEng1Supercharger",   skin = "Steel",    wall = 0.006 }, -- Starboard GE B-2 exhaust turbo-supercharger
                { id = "XEng1WaterRadiator0", skin = "Steel",    wall = 0.003 }, -- Starboard boom side-scoop glycol radiator
            },
        },
        ["MTG_R_BOTTOM"] = {
            critical_damage = 4.6,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = { durability = 2.2, skin = "Aluminum", thickness = 0.0013, spar = "FlangeBeam" },
            children = {"WHEEL_R"},
            radiator = { critical_damage = 1.2, volume = 0.34 },
            failures = {
                { "ENG1_OIL_RADIATOR_0_PIERCED", 0.55 },
            },
            innards = {
                { id = "XEng1OilRadiator0", skin = "Steel", wall = 0.003 }, -- Starboard chin oil/intercooler heat exchanger
                { id = "XUCShockRH",        skin = "Steel", wall = 0.006 }, -- Starboard retracted main gear oleo strut
            },
        },

        -- =====================================================================
        -- 5. PORT WING (SELF-SEALING FUEL CELLS + SPLIT FOWLER FLAPS)
        -- =====================================================================
        ["WING_L_IN"] = {
            critical_damage = 8.0,
            args = {-1},
            damage_boundary = 0.15,
            droppable = false,
            construction = { durability = 3.4, skin = "Aluminum", thickness = 0.0013, spar = "FlangeBeam" },
            children = {"WING_L_CENTER", "MTG_L", "FLAP_L_IN"},
            fuel_tank = { critical_damage = 2.2, volume = 260.0, integrity_loss_rate = 0.35 },
            failures = {
                { "FUEL_TANK_01_MINOR_LEAK",  0.35 },
                { "FUEL_TANK_01_MEDIUM_LEAK", 0.22 },
                { "FUEL_TANK_01_MAJOR_LEAK",  0.12 },
                { "FUEL_TANK_01_FIRE",        0.18 },
                { "FUEL_TANK_01_EXPLODED",    0.04 },
            },
            innards = {
                { count = 2, durability = 1.35, id = "XSparWLHIn", plenum = 0.25, skin = "Aluminum", wall = 0.010 },
                { id = "XFuelTank1", skin = "Rubber", wall = 0.020, lining = "FoamFilledRubber", plenum = 0.65 },
            },
        },
        ["WING_L_CENTER"] = {
            critical_damage = 6.4,
            args = {-1},
            damage_boundary = 0.15,
            droppable = false,
            construction = { durability = 2.8, skin = "Aluminum", thickness = 0.0011, spar = "FlangeBeam" },
            children = {"WING_L_OUT", "FLAP_L_OUT"},
            fuel_tank = { critical_damage = 1.9, volume = 210.0, integrity_loss_rate = 0.35 },
            failures = {
                { "FUEL_TANK_03_MINOR_LEAK",  0.35 },
                { "FUEL_TANK_03_MEDIUM_LEAK", 0.22 },
                { "FUEL_TANK_03_FIRE",        0.18 },
            },
            innards = {
                { count = 2, durability = 1.15, id = "XSparWLHMid", plenum = 0.20, skin = "Aluminum", wall = 0.008 },
                { id = "XFuelTank3",         skin = "Rubber", wall = 0.020, lining = "FoamFilledRubber", plenum = 0.65 },
                { id = "XCtrlLineAileronLH", skin = "Steel",  wall = 0.002, plenum = 0.001 },
            },
        },
        ["WING_L_OUT"] = {
            critical_damage = 4.4,
            args = {-1},
            damage_boundary = 0.15,
            droppable = false,
            construction = { durability = 2.0, skin = "Aluminum", thickness = 0.0009, spar = "FlangeBeam" },
            children = {"AILERON_L"},
            innards = {
                { count = 2, durability = 0.90, id = "XSparWLHOut", plenum = 0.16, skin = "Aluminum", wall = 0.006 },
            },
        },
        ["AILERON_L"] = {
            critical_damage = 1.8,
            args = {-1},
            damage_boundary = 0.50,
            droppable = false,
            construction = { durability = 0.9, skin = "Aluminum", thickness = 0.0006, spar = "Truss" },
        },
        ["FLAP_L_IN"] = {
            critical_damage = 2.4,
            args = {-1},
            damage_boundary = 0.45,
            droppable = false,
            construction = { durability = 1.4, skin = "Aluminum", thickness = 0.0010 },
        },
        ["FLAP_L_OUT"] = {
            critical_damage = 2.4,
            args = {-1},
            damage_boundary = 0.45,
            droppable = false,
            construction = { durability = 1.4, skin = "Aluminum", thickness = 0.0010 },
        },

        -- =====================================================================
        -- 6. STARBOARD WING (SELF-SEALING FUEL CELLS + SPLIT FOWLER FLAPS)
        -- =====================================================================
        ["WING_R_IN"] = {
            critical_damage = 8.0,
            args = {-1},
            damage_boundary = 0.15,
            droppable = false,
            construction = { durability = 3.4, skin = "Aluminum", thickness = 0.0013, spar = "FlangeBeam" },
            children = {"WING_R_CENTER", "MTG_R", "FLAP_R_IN"},
            fuel_tank = { critical_damage = 2.2, volume = 260.0, integrity_loss_rate = 0.35 },
            failures = {
                { "FUEL_TANK_02_MINOR_LEAK",  0.35 },
                { "FUEL_TANK_02_MEDIUM_LEAK", 0.22 },
                { "FUEL_TANK_02_MAJOR_LEAK",  0.12 },
                { "FUEL_TANK_02_FIRE",        0.18 },
                { "FUEL_TANK_02_EXPLODED",    0.04 },
            },
            innards = {
                { count = 2, durability = 1.35, id = "XSparWRHIn", plenum = 0.25, skin = "Aluminum", wall = 0.010 },
                { id = "XFuelTank2", skin = "Rubber", wall = 0.020, lining = "FoamFilledRubber", plenum = 0.65 },
            },
        },
        ["WING_R_CENTER"] = {
            critical_damage = 6.4,
            args = {-1},
            damage_boundary = 0.15,
            droppable = false,
            construction = { durability = 2.8, skin = "Aluminum", thickness = 0.0011, spar = "FlangeBeam" },
            children = {"WING_R_OUT", "FLAP_R_OUT"},
            fuel_tank = { critical_damage = 1.9, volume = 210.0, integrity_loss_rate = 0.35 },
            failures = {
                { "FUEL_TANK_04_MINOR_LEAK",  0.35 },
                { "FUEL_TANK_04_MEDIUM_LEAK", 0.22 },
                { "FUEL_TANK_04_FIRE",        0.18 },
            },
            innards = {
                { count = 2, durability = 1.15, id = "XSparWRHMid", plenum = 0.20, skin = "Aluminum", wall = 0.008 },
                { id = "XFuelTank4",         skin = "Rubber", wall = 0.020, lining = "FoamFilledRubber", plenum = 0.65 },
                { id = "XCtrlLineAileronRH", skin = "Steel",  wall = 0.002, plenum = 0.001 },
            },
        },
        ["WING_R_OUT"] = {
            critical_damage = 4.4,
            args = {-1},
            damage_boundary = 0.15,
            droppable = false,
            construction = { durability = 2.0, skin = "Aluminum", thickness = 0.0009, spar = "FlangeBeam" },
            children = {"AILERON_R"},
            innards = {
                { count = 2, durability = 0.90, id = "XSparWRHOut", plenum = 0.16, skin = "Aluminum", wall = 0.006 },
            },
        },
        ["AILERON_R"] = {
            critical_damage = 1.8,
            args = {-1},
            damage_boundary = 0.50,
            droppable = false,
            construction = { durability = 0.9, skin = "Aluminum", thickness = 0.0006, spar = "Truss" },
        },
        ["FLAP_R_IN"] = {
            critical_damage = 2.4,
            args = {-1},
            damage_boundary = 0.45,
            droppable = false,
            construction = { durability = 1.4, skin = "Aluminum", thickness = 0.0010 },
        },
        ["FLAP_R_OUT"] = {
            critical_damage = 2.4,
            args = {-1},
            damage_boundary = 0.45,
            droppable = false,
            construction = { durability = 1.4, skin = "Aluminum", thickness = 0.0010 },
        },

        -- =====================================================================
        -- 7. TWIN TAIL BOOMS & EMPENNAGE
        -- =====================================================================
        ["TAIL_LEFT_SIDE"] = {
            critical_damage = 4.6,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = { durability = 2.2, skin = "Aluminum", thickness = 0.0011, spar = "FlangeBeam" },
            children = {"FIN_L_BOTTOM", "STABILIZER_L_IN"},
            innards = {
                { id = "XCtrlLineElevator", skin = "Steel", wall = 0.002, plenum = 0.001 },
            },
        },
        ["TAIL_RIGHT_SIDE"] = {
            critical_damage = 4.6,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = { durability = 2.2, skin = "Aluminum", thickness = 0.0011, spar = "FlangeBeam" },
            children = {"FIN_R_BOTTOM", "STABILIZER_R_IN"},
            innards = {
                { id = "XCtrlLineRudder", skin = "Steel", wall = 0.002, plenum = 0.001 },
            },
        },
        ["FIN_L_BOTTOM"] = {
            critical_damage = 3.6,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = { durability = 1.8, skin = "Aluminum", thickness = 0.0009, spar = "FlangeBeam" },
            children = {"FIN_L_TOP", "RUDDER_L"},
            innards = {
                { id = "XSparKeelLIn", plenum = 0.20, skin = "Aluminum", wall = 0.005 },
            },
        },
        ["FIN_L_TOP"] = {
            critical_damage = 2.6,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = { durability = 1.3, skin = "Aluminum", thickness = 0.0008, spar = "FlangeBeam" },
            innards = {
                { id = "XSparKeelLOut", plenum = 0.20, skin = "Aluminum", wall = 0.004 },
            },
        },
        ["RUDDER_L"] = {
            critical_damage = 1.8,
            args = {-1},
            damage_boundary = 0.50,
            droppable = false,
            construction = { durability = 0.9, skin = "Aluminum", thickness = 0.0006, spar = "Truss" },
        },
        ["FIN_R_BOTTOM"] = {
            critical_damage = 3.6,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = { durability = 1.8, skin = "Aluminum", thickness = 0.0009, spar = "FlangeBeam" },
            children = {"FIN_R_TOP", "RUDDER_R"},
            innards = {
                { id = "XSparKeelRIn", plenum = 0.20, skin = "Aluminum", wall = 0.005 },
            },
        },
        ["FIN_R_TOP"] = {
            critical_damage = 2.6,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = { durability = 1.3, skin = "Aluminum", thickness = 0.0008, spar = "FlangeBeam" },
            innards = {
                { id = "XSparKeelROut", plenum = 0.20, skin = "Aluminum", wall = 0.004 },
            },
        },
        ["RUDDER_R"] = {
            critical_damage = 1.8,
            args = {-1},
            damage_boundary = 0.50,
            droppable = false,
            construction = { durability = 0.9, skin = "Aluminum", thickness = 0.0006, spar = "Truss" },
        },
        ["STABILIZER_L_IN"] = {
            critical_damage = 3.4,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = { durability = 1.6, skin = "Aluminum", thickness = 0.0009, spar = "FlangeBeam" },
            children = {"ELEVATOR_L"},
            innards = {
                { id = "XSparStabLHIn", skin = "Aluminum", wall = 0.004 },
            },
        },
        ["ELEVATOR_L"] = {
            critical_damage = 1.7,
            args = {-1},
            damage_boundary = 0.50,
            droppable = false,
            construction = { durability = 0.8, skin = "Aluminum", thickness = 0.0006, spar = "Truss" },
        },
        ["STABILIZER_R_IN"] = {
            critical_damage = 3.4,
            args = {-1},
            damage_boundary = 0.20,
            droppable = false,
            construction = { durability = 1.6, skin = "Aluminum", thickness = 0.0009, spar = "FlangeBeam" },
            children = {"ELEVATOR_R"},
            innards = {
                { id = "XSparStabRHIn", skin = "Aluminum", wall = 0.004 },
            },
        },
        ["ELEVATOR_R"] = {
            critical_damage = 1.7,
            args = {-1},
            damage_boundary = 0.50,
            droppable = false,
            construction = { durability = 0.8, skin = "Aluminum", thickness = 0.0006, spar = "Truss" },
        },

        -- =====================================================================
        -- 8. TRICYCLE UNDERCARRIAGE
        -- =====================================================================
        ["WHEEL_F"] = {
            critical_damage = 2.6,
            args = {-1},
            damage_boundary = 1.0,
            droppable = false,
            refractory = true,
            construction = { durability = 1.6, skin = "Steel", thickness = 0.0040, spar = "Rod" },
        },
        ["WHEEL_L"] = {
            critical_damage = 3.2,
            args = {-1},
            damage_boundary = 1.0,
            droppable = false,
            refractory = true,
            construction = { durability = 1.8, skin = "Steel", thickness = 0.0050, spar = "Rod" },
        },
        ["WHEEL_R"] = {
            critical_damage = 3.2,
            args = {-1},
            damage_boundary = 1.0,
            droppable = false,
            refractory = true,
            construction = { durability = 1.8, skin = "Steel", thickness = 0.0050, spar = "Rod" },
        },
    }),

    DamageParts = {},

    lights_data = {
        typename = "collection",
        lights = {
            [2] = {
                typename = "collection",
                lights = {
                    {
                        typename          = "spotlight",
                        connector         = "RESERV_SPOT_PTR",
                        argument          = 208,
                        dir_correction    = {elevation = math.rad(-12)},
                        dont_change_color = false,
                        angle_max         = math.rad(50),
                    },
                },
            },
            [3] = {
                typename = "collection",
                lights = {
                    {
                        typename  = "omnilight",
                        connector = "BANO_1",
                        color     = {0.99, 0.11, 0.3},
                        argument  = 190,
                    },
                    {
                        typename  = "omnilight",
                        connector = "BANO_2",
                        color     = {0.0, 0.894, 0.6},
                        argument  = 191,
                    },
                    {
                        typename  = "omnilight",
                        connector = "BANO_0",
                        color     = {1.0, 1.0, 1.0},
                        argument  = 192,
                    },
                },
            },
        },
    },
}

add_aircraft(P_38G)
