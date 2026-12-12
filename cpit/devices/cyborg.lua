-- Real hardware device map for Azeron Cyborg Keypad
-- Hardware: "Azeron LTD Azeron Keypad"

return {
  id = "cyborg",
  match = {
    name = "Azeron LTD Azeron Keypad",
  },
  grab = true,
  aliases = {
    -- Thumbstick axes
    abs_x = "ABS_X",
    abs_y = "ABS_Y",

    -- Thumb
    t1 = "KEY(713)",
    t2 = "KEY(709)",
    t3 = "KEY(708)",
    t4 = "KEY(707)",

    -- Index
    i1 = "KEY(706)",
    i2 = "KEY(291)",
    i3 = "KEY(296)",
    i4 = "KEY(300)",
    i5 = "KEY(704)",
    ie = "KEY(292)",

    -- Middle
    m1 = "KEY(705)",
    m2 = "KEY(290)",
    m3 = "KEY(295)",
    m4 = "KEY(299)",
    m5 = "KEY(303)",

    -- Ring
    r1 = "KEY(712)",
    r2 = "KEY(289)",
    r3 = "KEY(294)",
    r4 = "KEY(298)",
    r5 = "KEY(302)",

    -- Pinkie
    p1 = "KEY(711)",
    p2 = "KEY(288)",
    p3 = "KEY(293)",
    p4 = "KEY(297)",
    p5 = "KEY(301)",
    pe = "KEY(710)",
  },
}
