-- Real hardware device map for VKBsim Gladiator EVO R (right stick)
-- Hardware: Vendor=231d Product=0200 ("VKB-Sim (C) Alex Oz 2023  VKBsim Gladiator EVO R  ")

return {
  id = "vkb_right",
  match = {
    vendor = 0x231d,
    product = 0x0200,
    name = "VKB-Sim (C) Alex Oz 2023  VKBsim Gladiator EVO R  ",
  },
  grab = true,
  aliases = {
    -- Axes
    x      = "ABS_X",
    y      = "ABS_Y",
    rx     = "ABS_RX",
    ry     = "ABS_RY",
    twist  = "ABS_RZ",
    hat0x  = "ABS_HAT0X",
    hat0y  = "ABS_HAT0Y",

    -- Triggers & front grip
    t1a    = "BTN_TRIGGER",
    t1b    = "BTN_THUMB",
    t2a    = "BTN_TRIGGER_HAPPY6",
    t2b    = "BTN_TRIGGER_HAPPY5",
    i1     = "BTN_TOP",
    p1     = "BTN_TOP2",

    -- Thumb buttons
    th1    = "BTN_THUMB2",
    th2    = "BTN_TRIGGER_HAPPY4",

    -- Hat0 center click
    hat0c  = "KEY(717)", -- BTN_TRIGGER_HAPPY14

    -- Hat1 (5-way)
    hat1u  = "BTN_PINKIE",
    hat1r  = "BTN_BASE",
    hat1d  = "BTN_BASE2",
    hat1l  = "BTN_BASE3",
    hat1c  = "BTN_BASE4",

    -- Hat2 (4-way)
    hat2u  = "BTN_BASE5",
    hat2r  = "BTN_BASE6",
    hat2d  = "KEY(300)", -- 0x12c
    hat2l  = "KEY(301)", -- 0x12d

    -- Base F1-F3 buttons
    f1     = "BTN_TRIGGER_HAPPY11",
    f2     = "BTN_TRIGGER_HAPPY12",
    f3     = "BTN_TRIGGER_HAPPY13",
  },
}
