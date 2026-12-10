-- ============================================================================================================
-- [PTO'43] STANDALONE ORDNANCE - shared by the Kate, Val and Emily standalone mods
-- Every standalone ships an identical copy of this file. Declarations are guarded, so installing several
-- standalones (or the full [PTO'43] Modpack) never declares the same weapon twice.
-- Names use the PTO43SA_ prefix so they never collide with the Modpack's PTO_* weapons.
--
-- Weapon shapes are stock DCS models from "World War II AI Units" (free CoreMods): SC50, SC-250L2,
-- SC-500L2 and LT_F_5B. Ballistics and warheads are the Japanese ones (ported from the Modpack's
-- PTO43_aircraft_ammo.lua, Type 91 torpedo from the Community PTO Pack via the Modpack).
-- ============================================================================================================

local _ = _ or function(str) return str end

local CAT_BOMBS      = CAT_BOMBS or 1
local CAT_SHELLS     = CAT_SHELLS or 6
local CAT_TORPEDOES  = CAT_TORPEDOES or 11

local wsType_Weapon       = wsType_Weapon or 4
local wsType_Bomb         = wsType_Bomb or 5
local wsType_Bomb_A       = wsType_Bomb_A or 9
local wsType_Torpedo      = wsType_Torpedo or 8
local wsType_A_Torpedo    = wsType_A_Torpedo or 10
local WSTYPE_PLACEHOLDER  = WSTYPE_PLACEHOLDER or 0

_G.PTO43SA_Weapons_Declared = _G.PTO43SA_Weapons_Declared or {}
_G.PTO43SA_Weapon_Tables    = _G.PTO43SA_Weapon_Tables or {}
_G.PTO43SA_Loadouts_Declared = _G.PTO43SA_Loadouts_Declared or {}

local function safe_declare_weapon(tbl)
    if not tbl or not tbl.name then return end
    if _G.PTO43SA_Weapons_Declared[tbl.name] then return _G.PTO43SA_Weapon_Tables[tbl.name] or tbl end
    if declare_weapon then declare_weapon(tbl) end
    _G.PTO43SA_Weapons_Declared[tbl.name] = true
    _G.PTO43SA_Weapon_Tables[tbl.name] = tbl
    return tbl
end

-- wsType of a weapon declared here (resolved by declare_weapon), as ED does: attribute = SC_50.wsTypeOfWeapon
local function ws_of(name)
    local t = _G.PTO43SA_Weapon_Tables[name]
    return t and t.wsTypeOfWeapon
end

local function safe_declare_loadout(tbl)
    if not tbl or not tbl.CLSID then return end
    if _G.PTO43SA_Loadouts_Declared[tbl.CLSID] then return end
    -- a bomb/torpedo loadout must point to a declared weapon, otherwise db_scan crashes: skip it instead
    if (tbl.category == CAT_BOMBS or tbl.category == CAT_TORPEDOES) and type(tbl.attribute) ~= "table" then return end
    if db and db.Weapons and db.Weapons.ByCLSID and db.Weapons.ByCLSID[tbl.CLSID] then
        _G.PTO43SA_Loadouts_Declared[tbl.CLSID] = true
        return
    end
    if declare_loadout then declare_loadout(tbl) end
    _G.PTO43SA_Loadouts_Declared[tbl.CLSID] = true
end

local tracer_on_time = 0.01

-- ============================================================================================================
-- 1. SHELLS
-- ============================================================================================================

-- 7.7 mm (.303 British) for the Type 92 flexible gun and the Type 97 fixed gun (Vickers / Lewis copies)
safe_declare_weapon({
    category        = CAT_SHELLS,
    name            = "PTO43SA_77mm_Type92",
    user_name       = _("7.7mm Type 92 / Type 97"),
    model_name      = "tracer_bullet_white",
    v0              = 730.0,
    Dv0             = 0.0082,
    Da0             = 0.0004,
    Da1             = 0.0,
    mass            = 0.011,
    round_mass      = 0.024,
    explosive       = 0.0,
    life_time       = 4.0,
    caliber         = 7.7,
    s               = 0.0,
    j               = 0.0,
    l               = 0.0,
    charTime        = 0,
    cx              = {1.0, 0.912, 0.70, 0.25, 1.80},
    k1              = 4.8e-08,
    tracer_off      = 2.0,
    tracer_on       = tracer_on_time,
    cartridge       = 0,
    cartridge_mass  = 0,
    type_name       = "shell",
})

-- 7.7 mm incendiary (ED .303 B Mk6z pattern: 0.5 g filler, explosive = payload x 5.417)
safe_declare_weapon({
    category        = CAT_SHELLS,
    name            = "PTO43SA_77mm_Type92_INC",
    user_name       = _("7.7mm Type 92 incendiary"),
    model_name      = "pula",
    v0              = 730.0,
    Dv0             = 0.0082,
    Da0             = 0.0004,
    Da1             = 0.0,
    mass            = 0.0105,
    round_mass      = 0.024,
    explosive       = 0.0027085,
    payload         = 0.0005,
    payloadEffect   = "Thermal",
    payloadMaterial = "Phosphor",
    piercing_mass   = 0.0105,
    life_time       = 4.0,
    caliber         = 7.7,
    s               = 0.0,
    j               = 0.0,
    l               = 0.0,
    charTime        = 0,
    cx              = {1.0, 0.912, 0.70, 0.25, 1.80},
    k1              = 4.8e-08,
    tracer_off      = -1,
    tracer_on       = 0,
    cartridge       = 0,
    cartridge_mass  = 0,
    type_name       = "shell",
})

-- 20 mm Type 99 Model 1 (Oerlikon FF licence), 600 m/s, HE
safe_declare_weapon({
    category        = CAT_SHELLS,
    name            = "PTO43SA_20mm_Type99_1",
    user_name       = _("20mm Type 99-1 HE"),
    model_name      = "tracer_bullet_red",
    v0              = 600.0,
    Dv0             = 0.0080,
    Da0             = 0.0004,
    Da1             = 0.0,
    mass            = 0.128,
    round_mass      = 0.200,
    explosive       = 0.05417,   -- ED rule: payload x 5.417
    payload         = 0.010,     -- real filler [kg]
    payloadEffect   = "Concussion",
    payloadMaterial = "PETN",
    life_time       = 6.0,
    caliber         = 20.0,
    s               = 0.0,
    j               = 0.0,
    l               = 0.0,
    charTime        = 0,
    cx              = {1.3, 0.93, 0.55, 0.36, 1.80},
    k1              = 3.6e-08,
    tracer_off      = 3.0,
    tracer_on       = tracer_on_time,
    cartridge       = 0,
    cartridge_mass  = 0,
    type_name       = "shell",
})

-- ============================================================================================================
-- 2. BOMBS (Japanese ballistics and warheads, stock German bomb shapes of similar size)
-- ============================================================================================================

local function jp_bomb(name, user_name, shape, mass, caliber, L, I, cx_coeff, expl, piercing, hMin, char_time)
    return safe_declare_weapon({
        category         = CAT_BOMBS,
        name             = name,
        user_name        = user_name,
        model            = shape,
        wsTypeOfWeapon   = {wsType_Weapon, wsType_Bomb, wsType_Bomb_A, WSTYPE_PLACEHOLDER},
        scheme           = "bomb-common",
        type             = 0,
        mass             = mass,
        hMin             = hMin,
        hMax             = 12000.0,
        Cx               = 0.00124,
        VyHold           = -100.0,
        Ag               = -1.23,
        fm               = {mass = mass, caliber = caliber, cx_coeff = cx_coeff, L = L, I = I, Ma = 0.141, Mw = 2.24,
                            wind_sigma = 30, cx_factor = 100},
        warhead          = {mass = expl, expl_mass = expl, other_factors = {1, 1, 1}, obj_factors = {1, 1},
                            concrete_factors = {1, 1, 1}, cumulative_factor = 1, concrete_obj_factor = 1.0,
                            cumulative_thickness = 1.0, piercing_mass = piercing, caliber = caliber * 1000},
        shape_table_data = {{name = name, file = shape, life = 1, fire = {0, 1}, username = user_name, index = WSTYPE_PLACEHOLDER}},
        targeting_data   = {char_time = char_time},
    })
end

local CX_LD = {1.0, 0.39, 0.38, 0.236, 1.31}
local CX_SM = {1.0, 0.39, 0.60, 0.168, 1.31}

-- Type 97 No.6 land bomb, 60 kg (25 kg filling)
jp_bomb("PTO43SA_JP_TYPE97_60KG", _("Type 97 No.6 60 kg Land Bomb"), "SC50", 60.0, 0.200, 1.05, 4.5, CX_SM, 25.0, 1.0, 100.0, 20.60)
-- Type 98 No.25 land bomb, 250 kg (high-capacity, for land targets)
jp_bomb("PTO43SA_JP_TYPE98_250KG", _("Type 98 No.25 250 kg Land Bomb"), "SC-250L2", 250.0, 0.368, 1.64, 43.07, CX_LD, 96.0, 1.0, 100.0, 20.60)
-- Type 99 No.25 ordinary bomb, 250 kg (semi armour-piercing, for ships; ~60 kg filling)
jp_bomb("PTO43SA_JP_TYPE99_250KG", _("Type 99 No.25 250 kg Ordinary Bomb"), "SC-250L2", 250.0, 0.300, 1.88, 43.07, CX_LD, 60.0, 150.0, 100.0, 20.55)
-- Type 99 No.80 Mod 5, 800 kg armour-piercing bomb (Kate at Pearl Harbor; ~23 kg filling)
jp_bomb("PTO43SA_JP_TYPE99_800KG", _("Type 99 No.80 800 kg AP Bomb"), "SC-500L2", 800.0, 0.400, 2.42, 390.0, CX_SM, 23.0, 600.0, 200.0, 20.30)

-- ============================================================================================================
-- 3. TYPE 91 AERIAL TORPEDO (stock LT_F_5B shape: 450 mm, 5.36 m, same class as the Type 91's 450 mm, 5.27 m)
-- ============================================================================================================
local type91_mass = 838.0
local type91_warhead = {
    mass = 276.5, caliber = 450, expl_mass = 204, piercing_mass = 50, fantom = 0,
    other_factors = {4.0, 4.0, 4.0}, concrete_factors = {8.0, 8.0, 20.0}, concrete_obj_factor = 8.0,
    obj_factors = {8.0, 8.0}, cumulative_factor = 4.0, cumulative_thickness = 0.5, time_self_destruct = 300,
}
safe_declare_weapon({
    category        = CAT_TORPEDOES,
    name            = "PTO43SA_JP_TYPE91",
    user_name       = _("Type 91 Mod 2 Aerial Torpedo"),
    display_name_short = "Type91",
    scheme          = "unguided_stab_torpedo",
    class_name      = "wAmmunition",
    model           = "LT_F_5B",
    mass            = type91_mass,
    wsTypeOfWeapon  = {wsType_Weapon, wsType_Torpedo, wsType_A_Torpedo, WSTYPE_PLACEHOLDER},
    Head_Type = 0, Diam = 450.0, D_max = 3500.0, D_min = 100.0, V_min = -1.0, V_max = 320.0,
    H_max = 3.0, H_min = -100.0, Life_Time = 600.0, Nr_max = 4.0, v_mid = 21.6,
    shape_table_data = {{ name = "PTO43SA_JP_TYPE91", file = "LT_F_5B", life = 1, fire = {0, 1},
                          username = "Type 91 Aerial Torpedo", index = WSTYPE_PLACEHOLDER }},
    fm = {
        mass = type91_mass, caliber = 0.450, cx_coeff = {1, 0.39, 0.38, 0.236, 1.31}, L = 5.270,
        I = 1 / 12 * type91_mass * 5.270 * 5.270, Ma = 0.2, Mw = 0.4, wind_sigma = 0.0, wind_time = 0.0,
        Sw = 0.96, dCydA = {0.07, 0.036}, A = 0.96, maxAoa = 0.3, finsTau = 0.02, Ma_x = 0.1, Kw_x = 0.0005,
        calcAirFins = 0, fins_val_div = 10000, rho_w = 515, int_rho_y = 1.8, Sww = 0.96,
        splash_time = 1.4, splash_dt = 0.004,
    },
    autopilot = {
        delay = 2.0, Kpv = 0.03, Kdv = 0.0, Kiv = 0.00002, Kph = 20.5, Kdh = 3.0, Kih = 0.0,
        steady_depth = 3.0, hKp_err_croll = 0.0, roll_diff_correction = 1, fins_limit = 0.25,
        x_fins_limit = 0.0, vel_proj_div = 10.0, v_vel_limit = 25.0,
        hor_spir_on_time = 350, hor_spir_period = 30, hor_spir_power = 0.4,
    },
    air_stab_autopilot = {
        x_channel_delay = 0.6, delay = 1.2, op_time = 50, stab_dive_value = math.rad(2), Kconv = 300.0,
        Knv = 0.005, Kd = 0.4, Ki = 0.25, Kout = 1.0, Kx = 0.1, Krx = 2.0, fins_limit = math.rad(20),
        fins_limit_x = math.rad(5), Areq_limit = 10, max_side_N = 10, max_signal_Fi = math.rad(12),
        rotate_fins_output = 0, null_roll = math.rad(0),
    },
    engine = { thrust = 8600 },
    warhead = type91_warhead,
    warhead_water = type91_warhead,
})

-- ============================================================================================================
-- 4. LOADOUTS (CLSIDs used by the aircraft Pylons)
-- ============================================================================================================
safe_declare_loadout({
    category = CAT_BOMBS, CLSID = "PTO43SA_JP_TYPE97_60KG", Picture = "german_SC50.png",
    displayName = _("Type 97 No.6 60 kg Land Bomb"), Weight = 60.0, attribute = ws_of("PTO43SA_JP_TYPE97_60KG"),
    Cx_pil = 0.0008, Count = 1, Elements = {{ ShapeName = "SC50" }},
})
safe_declare_loadout({
    category = CAT_BOMBS, CLSID = "PTO43SA_JP_TYPE98_250KG", Picture = "german_SC250T1L2.png",
    displayName = _("Type 98 No.25 250 kg Land Bomb"), Weight = 250.0, attribute = ws_of("PTO43SA_JP_TYPE98_250KG"),
    Cx_pil = 0.0013, Count = 1, Elements = {{ ShapeName = "SC-250L2" }},
})
safe_declare_loadout({
    category = CAT_BOMBS, CLSID = "PTO43SA_JP_TYPE99_250KG", Picture = "german_SC250T1L2.png",
    displayName = _("Type 99 No.25 250 kg Ordinary Bomb"), Weight = 250.0, attribute = ws_of("PTO43SA_JP_TYPE99_250KG"),
    Cx_pil = 0.0013, Count = 1, Elements = {{ ShapeName = "SC-250L2" }},
})
safe_declare_loadout({
    category = CAT_BOMBS, CLSID = "PTO43SA_JP_TYPE99_800KG", Picture = "german_SC500L2.png",
    displayName = _("Type 99 No.80 800 kg AP Bomb"), Weight = 800.0, attribute = ws_of("PTO43SA_JP_TYPE99_800KG"),
    Cx_pil = 0.0018, Count = 1, Elements = {{ ShapeName = "SC-500L2" }},
})
safe_declare_loadout({
    category = CAT_TORPEDOES, CLSID = "PTO43SA_JP_TYPE91_TORPEDO", Picture = "fab100.png",
    displayName = _("Type 91 Mod 2 Aerial Torpedo"), Weight = type91_mass, attribute = ws_of("PTO43SA_JP_TYPE91"),
    Cx_pil = 0.0018, Count = 1, Elements = {{ ShapeName = "LT_F_5B" }},
})
