-- [PTO'43] Modpack: Shapes, Liveries and Textures are mounted by entry.lua

--[[
============================================================================================================
MOD: Mitsubishi Ki-21-II "Sally"                   [PTO'43] Standalone V4.0.0
AIRCRAFT TYPE: Imperial Japanese Army Air Force (IJAAF) Twin-Engine Heavy Bomber
POWERPLANT: 2x Mitsubishi Ha-101 14-Cylinder Air-Cooled Radial Engines (1,500 HP / 1,120 kW)
SFM: Master Suite v2.6 (2026-12-03 calibrated AI rules + Ki-21-II aerodata)

Model reworked in Blender 5.2; 4K PBR atlases (sally_A/B), 3-LOD EDM, 41 collision shells & 34 X-Ray innards.
============================================================================================================
]]

local turret_ammo_127 = { "50Browning_API_M8", "50Browning_T_M1" }
local turret_ammo_77  = { "762_B_T", "762_B_AP" }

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
    tbl.gun.rates                 = tbl.gun.rates or {850}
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
-- AIRCRAFT CORE DEFINITION: MITSUBISHI Ki-21-II "SALLY"
-- =============================================================================
ki21_sally = {
    Name                = 'ki21_sally',
    DisplayName         = _('[PTO43] Mitsubishi Ki-21-II "Sally"'),
    Picture             = current_mod_path..'/Textures/ImagesGUI/ki21_sally.png',
    Rate                = 30,
    Shape               = "sally",
    XRayShape           = "sally_X-Ray",

    propellorShapeType  = "3ARG_PROC_BLUR",
    propellorShapeName  = "sally_blade.FBX",
    propellorShapeBlurX = 1.0,
    prop_blades_count   = 3,
    prop_locations      = {
        {3.755, -0.029, -2.650}, {0.0, 0.0, 0.0},
        {3.755, -0.029,  2.640}, {0.0, 0.0, 0.0},
    },

    shape_table_data = {
        {
            file     = 'sally',
            life     = 26,
            vis      = 3,
            fire     = {300, 2},
            username = 'ki21_sally',
            index    = WSTYPE_PLACEHOLDER,
        },
    },

    mapclasskey = "P0091000027",
    attribute   = {wsType_Air, wsType_Airplane, wsType_Intruder, WSTYPE_PLACEHOLDER, "Strategic bombers"},
    Categories  = {},

    LandRWCategories    = { [1] = { Name = "Runway" } },
    TakeOffRWCategories = { [1] = { Name = "Runway" } },

    -- =========================================================================
    -- 1. DIMENSIONS, MASS & AIRSPEEDS (Master Suite v2.6 PTO-08 Ki-21-II Sally)
    -- =========================================================================
    M_empty    = 6070,
    M_nominal  = 8700,
    M_max      = 10610,
    M_fuel_max = 2650,

    wing_area       = 69.6,
    wing_span       = 22.5,
    wing_type       = 0,
    wing_root_chord = 4.20,
    wing_tip_chord  = 1.90,
    wing_sweep      = 4.5,
    length          = 16.0,
    height          = 4.30,

    V_max_sea_level = 250.0, -- [m/s] v2.6: AI speed cap kept high (real Vmax SL = 119.4 m/s / 430 km/h)
    V_max_h         = 212.0, -- [m/s] v2.6: AI speed cap kept high (real Vmax alt = 132.8 m/s / 478 km/h @ 4400 m)
    V_max_altitude  = 212.0,
    V_opt           = 95.0,
    V_take_off      = 42.2,
    V_land          = 40.5,
    Vy_max          = 8.2,
    H_max           = 10000,
    Mach_max        = 0.65,

    thrust_sum_max           = 3141,
    thrust_sum_ab            = 3141,
    average_fuel_consumption = 0.053,
    CAS_min                  = 36.2,
    Ny_min                   = -2.0,
    Ny_max                   = 4.5,
    Ny_max_e                 = 5.0,
    AOA_take_off             = 0.14,
    bank_angle_max           = 30,
    flaps_maneuver           = 0.3,
    range                    = 2700,
    RCS                      = 18.0,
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

    -- Landing gear ground contact measured in Blender (frame 200, gear extended)
    main_gear_pos                            = { 1.350, -1.940,  2.660},
    main_gear_amortizer_direct_stroke        = 0.0,
    main_gear_amortizer_reversal_stroke      = 0.0,
    main_gear_amortizer_normal_weight_stroke = 0.0,
    nose_gear_pos                            = {-9.230, -0.074,  0.000},
    nose_gear_amortizer_direct_stroke        = 0.0,
    nose_gear_amortizer_reversal_stroke      = 0.0,
    nose_gear_amortizer_normal_weight_stroke = 0.0,
    wing_tip_pos                             = { 0.055,  1.038, 11.255},
    nose_gear_wheel_diameter                 = 0.429,
    main_gear_wheel_diameter                 = 0.980,

    engines_count = 2,

    -- =========================================================================
    -- 2. EXHAUSTS (2x Mitsubishi Ha-101)
    -- =========================================================================
    engines_nozzles = {
        [1] = { pos = {2.35, -0.10, -3.27}, elevation = math.rad(-4.0), azimuth = math.rad(-14.0),
                diameter = 0.12, exhaust_length_ab = 0.0, exhaust_length_ab_K = 0.0, smokiness_level = 0.040, engine_number = 1 },
        [2] = { pos = {2.35, -0.10, -2.03}, elevation = math.rad(-4.0), azimuth = math.rad( 14.0),
                diameter = 0.12, exhaust_length_ab = 0.0, exhaust_length_ab_K = 0.0, smokiness_level = 0.040, engine_number = 1 },
        [3] = { pos = {2.35, -0.10,  2.03}, elevation = math.rad(-4.0), azimuth = math.rad(-14.0),
                diameter = 0.12, exhaust_length_ab = 0.0, exhaust_length_ab_K = 0.0, smokiness_level = 0.040, engine_number = 2 },
        [4] = { pos = {2.35, -0.10,  3.27}, elevation = math.rad(-4.0), azimuth = math.rad( 14.0),
                diameter = 0.12, exhaust_length_ab = 0.0, exhaust_length_ab_K = 0.0, smokiness_level = 0.040, engine_number = 2 },
    },

    -- =========================================================================
    -- 3. CREW (5 stations matching SALLY_dcs_work.blend & X-Ray)
    -- =========================================================================
    crew_size = 5,
    crew_members = {
        [1] = { pilot_name = "pilot_bf109", ejection_seat_name = 0, drop_canopy_name = 0, pos = { 2.75,  0.65, -0.31}, role = "pilot",     role_display_name = _("Pilot") },
        [2] = { pilot_name = "pilot_bf109", ejection_seat_name = 0, drop_canopy_name = 0, pos = { 2.75,  0.65,  0.29}, role = "copilot",   role_display_name = _("Co-Pilot") },
        [3] = { pilot_name = "pilot_bf109", ejection_seat_name = 0, drop_canopy_name = 0, pos = { 4.67, -0.10,  0.00}, role = "navigator", role_display_name = _("Bombardier / Nose Gunner") },
        [4] = { pilot_name = "pilot_bf109", ejection_seat_name = 0, drop_canopy_name = 0, pos = {-3.05,  0.90,  0.00}, role = "gunner",    role_display_name = _("Dorsal Turret Gunner") },
        [5] = { pilot_name = "pilot_bf109", ejection_seat_name = 0, drop_canopy_name = 0, pos = {-5.40, -0.25,  0.00}, role = "gunner",    role_display_name = _("Ventral Gunner") },
    },

    -- =========================================================================
    -- 4. FIRES
    -- =========================================================================
    fires_pos = {
        [1]  = { 2.60, -0.03, -2.65},
        [2]  = { 2.60, -0.03,  2.65},
        [3]  = {-0.60, -0.45,  0.00},
        [4]  = { 0.10, -0.04, -1.50},
        [5]  = { 0.10, -0.04,  1.50},
        [6]  = {-0.20,  0.30, -4.60},
        [7]  = {-0.20,  0.30,  4.60},
        [8]  = {-8.40,  0.35,  0.00},
        [9]  = {-8.40,  0.36,  1.80},
        [10] = {-8.40,  0.36, -1.80},
        [11] = {-2.20,  0.95,  0.00},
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
    -- 5. DEFENSIVE GUNS (rig args: 450/451 dorsal, 452/453 nose, 454/455 ventral)
    -- =========================================================================
    Guns = {
        TurretMount("DorsalTurret",
            { muzzle_pos_connector = "Gun_point_2", aft_gun_mount = false,
              supply = { shells = turret_ammo_127, mixes = {{1, 2, 1, 2}}, count = 500 },
              effective_fire_distance = 1000,
              gun = { max_burst_length = 35, rates = {750} },
            },
            { name = "DorsalTurret", H_Arg = 450, V_Arg = 451,
              H_Min = -180.0, H_Max = 180.0, V_Min = -5.0, V_Max = 75.0,
              H_Vel = 45.0, V_Vel = 45.0, crewMemberInCommandIdx = 4 }
        ),
        TurretMount("NoseTurret",
            { muzzle_pos_connector = "Gun_point_1", aft_gun_mount = false,
              supply = { shells = turret_ammo_77, mixes = {{1, 2, 1, 2}}, count = 800 },
              effective_fire_distance = 800,
              gun = { max_burst_length = 40, rates = {900} },
            },
            { name = "NoseTurret", H_Arg = 452, V_Arg = 453,
              H_Min = -35.0, H_Max = 35.0, V_Min = -35.0, V_Max = 35.0,
              H_Vel = 45.0, V_Vel = 45.0, crewMemberInCommandIdx = 3 }
        ),
        TurretMount("VentralTurret",
            { muzzle_pos_connector = "Gun_point_3", aft_gun_mount = true,
              azimuth_initial = math.rad(180.0),
              supply = { shells = turret_ammo_77, mixes = {{1, 2, 1, 2}}, count = 800 },
              effective_fire_distance = 800,
              gun = { max_burst_length = 40, rates = {900} },
            },
            { name = "VentralTurret", H_Arg = 454, V_Arg = 455,
              H_Min = -35.0, H_Max = 35.0, V_Min = -45.0, V_Max = 5.0,
              H_Vel = 45.0, V_Vel = 45.0, crewMemberInCommandIdx = 5 }
        ),
    },

    -- =========================================================================
    -- 6. BOMB BAY PYLONS (hatch1..8 doors = arg 26; 1000 kg max)
    -- =========================================================================
    Pylons = {
        pylon(1, 0, 0, 0, 0, {use_full_connector_position = false, connector = "Pylon1", arg = 26},
        {
            { CLSID = "PTO_JP_TYPE98_250KG",    arg_value = 1.0 },
            { CLSID = "PTO_JP_TYPE97_60KG",     arg_value = 1.0 },
            { CLSID = "SC_50",                  arg_value = 1.0 },
            { CLSID = "SC_250",                 arg_value = 1.0 },
            { CLSID = "{AN-M64}",               arg_value = 1.0 },
        }),
        pylon(2, 0, 0, 0, 0, {use_full_connector_position = false, connector = "Pylon1.001", arg = 26},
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

    -- =========================================================================
    -- 7. STANDARD FLIGHT MODEL (Master Suite v2.6 - 2026-12-03)
    -- =========================================================================
    SFM_Data = {
        aerodynamics = {
            Cy0         = 0.1968,
            Mzalfa      = 6.8000,
            Mzalfadt    = 0.825,
            kjx         = 1.4330,
            kjz         = 0.0011,
            Czbe        = -0.0128,

            cx_gear     = 0.0224,
            cx_flap     = 0.0497,
            cy_flap     = 0.4317,
            cx_brk      = 0.07019,

            table_data = {
                --      M     Cx0      Cya      B       B4     Omxmax  Aldop  Cymax
                [1]  = {0.00, 0.03168, 0.075, 0.06407, 0.41053, 0.026,  9.68, 0.913},
                [2]  = {0.08, 0.03168, 0.075, 0.06448, 0.28737, 0.179, 11.85, 1.071},
                [3]  = {0.15, 0.03093, 0.076, 0.06554, 0.24550, 0.384, 13.18, 1.168},
                [4]  = {0.24, 0.03006, 0.077, 0.06798, 0.14369, 0.563, 13.81, 1.217},
                [5]  = {0.34, 0.02929, 0.078, 0.07244, 0.10674, 0.640, 13.88, 1.192},
                [6]  = {0.44, 0.02880, 0.078, 0.07945, 0.08211, 0.550, 12.62, 1.034},
                [7]  = {0.55, 0.02880, 0.078, 0.09185, 0.16421, 0.259,  9.50, 0.791},
                [8]  = {0.65, 0.02880, 0.078, 0.11094, 0.41053, 0.144,  6.85, 0.584},
                [9]  = {0.75, 0.02880, 0.062, 0.14644, 1.64213, 0.077,  5.67, 0.389},
                [10] = {0.85, 0.02880, 0.041, 0.23087, 6.56851, 0.029,  4.65, 0.219},
            },
        },

        engine = {
            Nominal_RPM           = 2450.0,
            Nmg                   = 23.0,
            MinRUD                = 0,
            MaxRUD                = 1,
            MaksRUD               = 1.00,
            ForsRUD               = 1.00,
            typeng                = 2,
            type                  = "Radial", -- Obligatorio con XRayShape (evita parada de motores)
            Startup_Prework       = 12,
            Startup_RPMs          = { {0, 0}, {1, 66}, {4.6, 66}, {5, 300}, {5.5, 450}, {7, 500}, {9, 800}, {12, 900} },
            Startup_Ignition_Time = 7,
            Shutdown_Duration     = 6.8,
            cylinder_firing_order = {1, 10, 5, 14, 9, 4, 13, 8, 3, 12, 7, 2, 11, 6},

            Displ                 = 42.10, -- Mitsubishi Ha-101 [L]
            Stroke                = 0.170,
            V_pist_0              = 13.88,
            k_Eps                 = 6.50,
            k_gearbox             = 1.43,

            hMaxEng               = 4.4,
            k_boost               = 1.38,
            k_cfug                = 0.0015,
            k_vel                 = 0.013,
            k_adiab_1             = 0.023,  -- Master Suite v2.6 1S supercharger
            k_adiab_2             = 0.045,  -- Master Suite v2.6 1S supercharger
            k_after_cool          = 0,      -- Master Suite v2.6 1S supercharger
            MAX_Manifold_P_1      = 133300,
            MAX_Manifold_P_2      = 153300,
            MAX_Manifold_P_3      = 166600,

            dpdh_m                = 2400,
            dpdh_f                = 2400,
            cemax                 = 0.37,
            cefor                 = 0.37,

            table_data = {
                --      M     Pmax (N)
                [1]  = {0.00, 12738.9},
                [2]  = {0.08, 12113.4},
                [3]  = {0.15, 11465.0},
                [4]  = {0.24, 10675.2},
                [5]  = {0.34,  9872.7},
                [6]  = {0.44,  9082.8},
                [7]  = {0.55,  8382.2},
                [8]  = {0.65,  7910.9},
                [9]  = {0.75,  7605.1},
                [10] = {0.85,  6025.5},
            },

            dcx_eng               = 0.022,
            Nu_0                  = 1.20,   -- Master Suite v2.6
            Nu_1                  = 0.87,
            Nu_2                  = 0.0010,
            N_indic_0             = 1120000, -- FIX v1.4: [W] Ha-101 1502 HP de la hoja v2.7 (antes 572930, la mitad)
            N_fr_0                = 0.0788, -- FIX v1.4: 0.072 x N_indic_0 / 1023040
            N_fr_1                = 0.0219, -- FIX v1.4: 0.020 x N_indic_0 / 1023040
            P_oil                 = 495438,
            k_oil                 = 0.00004,
            k_piston              = 3000,
            k_reg                 = 0.0050,
            prop_direction        = 1,
            Init_Mom              = 220,
            D_prop                = 3.40,
            MOI_prop              = 46.0,
            prop_pitch_min        = 18.0,
            prop_pitch_max        = 50.0,
            prop_pitch_feather    = 85.0,
            prop_blades_count     = 3,
        },
    },

    -- =========================================================================
    -- 8. DAMAGE MODEL (41 Collision Shells + 34 X-Ray Innards)
    -- =========================================================================
    Damage = verbose_to_dmg_properties({
        -- 1. Nose & Bombardier/Gunner Compartment
        ["NOSE_BOTTOM"] = {
            args = {-1},
            critical_damage = 7.0,
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 2.2, skin = "Aluminum", thickness = 0.0010, spar = "Truss"},
            children = {"NOSE_LEFT_SIDE", "NOSE_RIGHT_SIDE"},
            innards = {
                { id = "XCrew2" },  -- Nose bombardier / bow gunner torso
                { id = "XCrew2H" }, -- Nose bombardier / bow gunner head
            },
        },
        ["NOSE_LEFT_SIDE"] = {
            args = {-1},
            critical_damage = 6.0,
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 2.0, skin = "Aluminum", thickness = 0.0010},
        },
        ["NOSE_RIGHT_SIDE"] = {
            args = {-1},
            critical_damage = 6.0,
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 2.0, skin = "Aluminum", thickness = 0.0010},
        },

        -- 2. Flight Deck, Fuselage & Dorsal Turret
        ["COCKPIT"] = {
            args = {-1},
            critical_damage = 5.5,
            damage_boundary = 0.25,
            droppable = false,
            construction = {durability = 2.0, skin = "Glass", thickness = 0.0035, spar = "Truss"},
            innards = {
                { id = "XCrew0" },          -- Pilot torso
                { id = "XCrew0H" },         -- Pilot head
                { id = "XCrew1" },          -- Co-Pilot torso
                { id = "XCrew1H" },         -- Co-Pilot head
                { id = "XCtrlCrew0Stick", skin = "Steel", wall = 0.025 },
            },
        },
        ["CABIN_LEFT_SIDE"] = {
            args = {-1},
            critical_damage = 12.0,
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
            args = {-1},
            critical_damage = 12.0,
            damage_boundary = 0.25,
            droppable = false,
            construction = {durability = 2.5, skin = "Aluminum", thickness = 0.0012, spar = "Truss"},
            children = {"WING_R_IN"},
        },
        ["FUSELAGE_BOTTOM"] = {
            args = {-1},
            critical_damage = 16.0,
            damage_boundary = 0.25,
            droppable = false,
            construction = {durability = 2.8, skin = "Aluminum", thickness = 0.0014, spar = "Truss"},
            children = {"CABIN_LEFT_SIDE", "CABIN_RIGHT_SIDE", "TAIL_LEFT_SIDE", "TAIL_RIGHT_SIDE"},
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
            args = {-1},
            critical_damage = 4.5,
            damage_boundary = 0.25,
            droppable = false,
            construction = {durability = 1.8, skin = "Glass", thickness = 0.0040, spar = "Truss"},
            innards = {
                { id = "XCrew3" },  -- Dorsal gunner torso
                { id = "XCrew3H" }, -- Dorsal gunner head
            },
        },

        -- 3. Port Powerplant & Nacelle (Ha-101 #0)
        ["ENGINE_L"] = {
            args = {-1},
            critical_damage = 8.5,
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
            args = {-1},
            critical_damage = 3.0,
            droppable = true,
            construction = {durability = 1.8, skin = "Steel", thickness = 0.0040, spar = "Rod"},
        },
        ["MTG_L"] = {
            args = {-1},
            critical_damage = 8.0,
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 2.2, skin = "Aluminum", thickness = 0.0012},
            children = {"ENGINE_L", "MTG_L_BOTTOM"},
        },
        ["MTG_L_BOTTOM"] = {
            args = {-1},
            critical_damage = 7.5,
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 2.2, skin = "Aluminum", thickness = 0.0012},
            children = {"WHEEL_L"},
            radiator = {critical_damage = 1.2, volume = 0.35},
            innards = {
                { id = "XEng0OilRadiator0", skin = "Steel", wall = 0.003 },
            },
        },

        -- 4. Starboard Powerplant & Nacelle (Ha-101 #1)
        ["ENGINE_R"] = {
            args = {-1},
            critical_damage = 8.5,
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
            args = {-1},
            critical_damage = 3.0,
            droppable = true,
            construction = {durability = 1.8, skin = "Steel", thickness = 0.0040, spar = "Rod"},
        },
        ["MTG_R"] = {
            args = {-1},
            critical_damage = 8.0,
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 2.2, skin = "Aluminum", thickness = 0.0012},
            children = {"ENGINE_R", "MTG_R_BOTTOM"},
        },
        ["MTG_R_BOTTOM"] = {
            args = {-1},
            critical_damage = 7.5,
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 2.2, skin = "Aluminum", thickness = 0.0012},
            children = {"WHEEL_R"},
            radiator = {critical_damage = 1.2, volume = 0.35},
            innards = {
                { id = "XEng1OilRadiator0", skin = "Steel", wall = 0.003 },
            },
        },

        -- 5. Port Wing & Control Surfaces
        ["WING_L_IN"] = {
            args = {-1},
            critical_damage = 14.0,
            damage_boundary = 0.15,
            droppable = true,
            construction = {durability = 3.2, skin = "Aluminum", thickness = 0.0014, spar = "FlangeBeam"},
            children = {"WING_L_CENTER", "MTG_L", "FLAP_L"},
            fuel_tank = {critical_damage = 2.5, volume = 1100.0, integrity_loss_rate = 0.60},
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
            args = {-1},
            critical_damage = 11.0,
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
            args = {-1},
            critical_damage = 7.0,
            damage_boundary = 0.15,
            droppable = true,
            construction = {durability = 2.0, skin = "Aluminum", thickness = 0.0010, spar = "FlangeBeam"},
            children = {"AILERON_L"},
            innards = {
                { count = 2, durability = 0.90, id = "XSparWLHOut", plenum = 0.20, skin = "Aluminum", wall = 0.008 },
            },
        },
        ["AILERON_L"] = {
            args = {-1},
            critical_damage = 2.5,
            damage_boundary = 0.50,
            droppable = true,
            construction = {durability = 1.0, skin = "Fabric", thickness = 0.0006, spar = "Truss"},
        },
        ["FLAP_L"] = {
            args = {-1},
            critical_damage = 3.5,
            damage_boundary = 0.50,
            droppable = false,
            construction = {durability = 1.5, skin = "Aluminum", thickness = 0.0010},
        },

        -- 6. Starboard Wing & Control Surfaces
        ["WING_R_IN"] = {
            args = {-1},
            critical_damage = 14.0,
            damage_boundary = 0.15,
            droppable = true,
            construction = {durability = 3.2, skin = "Aluminum", thickness = 0.0014, spar = "FlangeBeam"},
            children = {"WING_R_CENTER", "MTG_R", "FLAP_R"},
            fuel_tank = {critical_damage = 2.5, volume = 1100.0, integrity_loss_rate = 0.60},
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
            args = {-1},
            critical_damage = 11.0,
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
            args = {-1},
            critical_damage = 7.0,
            damage_boundary = 0.15,
            droppable = true,
            construction = {durability = 2.0, skin = "Aluminum", thickness = 0.0010, spar = "FlangeBeam"},
            children = {"AILERON_R"},
            innards = {
                { count = 2, durability = 0.90, id = "XSparWRHOut", plenum = 0.20, skin = "Aluminum", wall = 0.008 },
            },
        },
        ["AILERON_R"] = {
            args = {-1},
            critical_damage = 2.5,
            damage_boundary = 0.50,
            droppable = true,
            construction = {durability = 1.0, skin = "Fabric", thickness = 0.0006, spar = "Truss"},
        },
        ["FLAP_R"] = {
            args = {-1},
            critical_damage = 3.5,
            damage_boundary = 0.50,
            droppable = false,
            construction = {durability = 1.5, skin = "Aluminum", thickness = 0.0010},
        },

        -- 7. Tail & Empennage
        ["TAIL_LEFT_SIDE"] = {
            args = {-1},
            critical_damage = 8.0,
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 2.2, skin = "Aluminum", thickness = 0.0010},
            children = {"TAIL"},
        },
        ["TAIL_RIGHT_SIDE"] = {
            args = {-1},
            critical_damage = 8.0,
            damage_boundary = 0.20,
            droppable = false,
            construction = {durability = 2.2, skin = "Aluminum", thickness = 0.0010},
        },
        ["TAIL"] = {
            args = {-1},
            critical_damage = 11.0,
            damage_boundary = 0.20,
            droppable = true,
            construction = {durability = 2.8, skin = "Aluminum", thickness = 0.0012, spar = "FlangeBeam"},
            children = {"FIN_L_BOTTOM", "STABILIZER_L_IN", "STABILIZER_R_IN", "WHEEL_REAR"},
        },
        ["FIN_L_BOTTOM"] = {
            args = {-1},
            critical_damage = 7.0,
            damage_boundary = 0.20,
            droppable = true,
            construction = {durability = 2.0, skin = "Aluminum", thickness = 0.0010, spar = "FlangeBeam"},
            children = {"FIN_L_TOP"},
            innards = {
                { id = "XSparKeelIn", plenum = 0.25, skin = "Aluminum", wall = 0.006 },
            },
        },
        ["FIN_L_TOP"] = {
            args = {-1},
            critical_damage = 5.0,
            damage_boundary = 0.20,
            droppable = true,
            construction = {durability = 1.8, skin = "Aluminum", thickness = 0.0008, spar = "FlangeBeam"},
            children = {"RUDDER"},
            innards = {
                { id = "XSparKeelOut", plenum = 0.25, skin = "Aluminum", wall = 0.005 },
            },
        },
        ["RUDDER"] = {
            args = {-1},
            critical_damage = 3.5,
            damage_boundary = 0.50,
            droppable = true,
            construction = {durability = 1.0, skin = "Fabric", thickness = 0.0005},
        },
        ["STABILIZER_L_IN"] = {
            args = {-1},
            critical_damage = 7.0,
            damage_boundary = 0.20,
            droppable = true,
            construction = {durability = 2.0, skin = "Aluminum", thickness = 0.0010, spar = "FlangeBeam"},
            children = {"STABILIZER_L_OUT"},
            innards = {
                { id = "XSparStabLHIn", skin = "Aluminum", wall = 0.006 },
            },
        },
        ["STABILIZER_L_OUT"] = {
            args = {-1},
            critical_damage = 5.0,
            damage_boundary = 0.20,
            droppable = true,
            construction = {durability = 1.8, skin = "Aluminum", thickness = 0.0008, spar = "FlangeBeam"},
            children = {"ELEVATOR_L"},
        },
        ["ELEVATOR_L"] = {
            args = {-1},
            critical_damage = 3.0,
            damage_boundary = 0.50,
            droppable = true,
            construction = {durability = 1.0, skin = "Fabric", thickness = 0.0005},
        },
        ["STABILIZER_R_IN"] = {
            args = {-1},
            critical_damage = 7.0,
            damage_boundary = 0.20,
            droppable = true,
            construction = {durability = 2.0, skin = "Aluminum", thickness = 0.0010, spar = "FlangeBeam"},
            children = {"STABILIZER_R_OUT"},
            innards = {
                { id = "XSparStabRHIn", skin = "Aluminum", wall = 0.006 },
            },
        },
        ["STABILIZER_R_OUT"] = {
            args = {-1},
            critical_damage = 5.0,
            damage_boundary = 0.20,
            droppable = true,
            construction = {durability = 1.8, skin = "Aluminum", thickness = 0.0008, spar = "FlangeBeam"},
            children = {"ELEVATOR_R"},
        },
        ["ELEVATOR_R"] = {
            args = {-1},
            critical_damage = 3.0,
            damage_boundary = 0.50,
            droppable = true,
            construction = {durability = 1.0, skin = "Fabric", thickness = 0.0005},
        },

        -- 8. Undercarriage
        ["WHEEL_L"] = {
            args = {-1},
            critical_damage = 5.0,
            damage_boundary = 1.0,
            droppable = false,
            refractory = true,
            construction = {durability = 2.5, skin = "Steel", thickness = 0.0050, spar = "Rod"},
        },
        ["WHEEL_R"] = {
            args = {-1},
            critical_damage = 5.0,
            damage_boundary = 1.0,
            droppable = false,
            refractory = true,
            construction = {durability = 2.5, skin = "Steel", thickness = 0.0050, spar = "Rod"},
        },
        ["WHEEL_REAR"] = {
            args = {-1},
            critical_damage = 3.0,
            damage_boundary = 1.0,
            droppable = false,
            refractory = true,
            construction = {durability = 1.8, skin = "Steel", thickness = 0.0030, spar = "Rod"},
        },
    }),

    DamageParts = {},

    -- =========================================================================
    -- 9. LIGHTS RIGGING (MAIN_SPOT_PTR_01/02, BANO_0/1/2)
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

add_aircraft(ki21_sally)
