-- Real hardware device map for Winwing Orion Throttle Base II + F18 HANDLE
-- Hardware: Vendor=4098 Product=be62 ("Winwing WINWING Orion Throttle Base II + F18 HANDLE")

return {
  id = "orion2",
  match = {
    vendor = 0x4098,
    product = 0xbe62,
    name = "Winwing WINWING Orion Throttle Base II + F18 HANDLE",
  },
  grab = true,
  aliases = {
    -- Axes
    i_x     = "ABS_X",        -- abs(0): Index slew mini-stick X
    i_y     = "ABS_Y",        -- abs(1): Index slew mini-stick Y
    m_axis  = "ABS_Z",        -- abs(2): Middle finger axis
    thr_r   = "ABS_RX",       -- abs(3): Right throttle
    thr_l   = "ABS_RY",       -- abs(4): Left throttle
    slider  = "ABS_THROTTLE", -- abs(6): Slider
    dial    = "ABS_RUDDER",   -- abs(7): Auxiliary lever / dial axis

    -- Roll switch
    roll_up     = "KEY(741)",
    roll_center = "KEY(742)",
    roll_down   = "KEY(743)",

    -- Pitch switch
    pitch_up     = "KEY(744)",
    pitch_center = "KEY(745)",
    pitch_down   = "KEY(746)",

    -- Push buttons
    eng_dis = "KEY(747)",

    -- HDG dial
    hdg_minus = "KEY(752)",
    hdg_plus  = "KEY(753)",
    hdg_push  = "KEY(754)",

    -- CRS dial
    crs_minus = "KEY(755)",
    crs_plus  = "KEY(756)",
    crs_push  = "KEY(757)",

    -- Panel LTS dial
    panel_lts_minus = "KEY(758)",
    panel_lts_plus  = "KEY(759)",
    panel_lts_push  = "KEY(760)",

    -- Master Safe
    master_safe_up     = "KEY(748)",
    master_safe_center = "KEY(749)",
    master_safe_down   = "KEY(750)",

    -- Jettison
    jett = "KEY(751)",

    -- A/G, A/A, Center Red
    center_red = "KEY(735)",
    a_g        = "KEY(736)",
    a_a        = "KEY(737)",

    -- HMD dial
    hmd_minus = "KEY(738)",
    hmd_plus  = "KEY(739)",
    hmd_push  = "KEY(740)",

    -- Launch Bar
    launch_bar_up   = "KEY(720)",
    launch_bar_down = "KEY(721)",

    -- Hook
    hook_up   = "KEY(722)",
    hook_down = "KEY(723)",

    -- Wing Fold
    wing_fold_fold   = "KEY(724)",
    wing_fold_hold   = "KEY(725)",
    wing_fold_spread = "KEY(726)",
    wing_fold_push   = "KEY(727)",

    -- Landing Gear
    ldg_gear_up   = "KEY(728)",
    ldg_gear_down = "KEY(729)",

    -- Parking Brake
    park_brk_up   = "KEY(730)",
    park_brk_down = "KEY(731)",

    -- Flap
    flap_up     = "KEY(732)",
    flap_center = "KEY(733)",
    flap_down   = "KEY(734)",

    -- --- Throttle Grip ---

    -- Pinkie
    p1_forward = "KEY(290)",
    p1_center  = "KEY(291)",
    p1_back    = "KEY(292)",
    p2         = "KEY(293)",

    -- Ring
    r = "KEY(294)",

    -- Index push
    i_push = "KEY(709)",

    -- Thumb 1 (hat + push)
    t1_push    = "KEY(295)",
    t1_up      = "KEY(296)",
    t1_forward = "KEY(297)",
    t1_down    = "KEY(298)",
    t1_back    = "KEY(299)",

    -- Thumb 2 (hat + push)
    t2_push    = "KEY(300)",
    t2_up      = "KEY(301)",
    t2_forward = "KEY(302)",
    t2_down    = "KEY(303)",
    t2_back    = "KEY(704)",

    -- Thumb 3 (3-state toggle)
    t3_forward = "KEY(705)",
    t3_center  = "KEY(706)",
    t3_back    = "KEY(707)",

    -- Thumb 4
    t4 = "KEY(708)",
  },
}
