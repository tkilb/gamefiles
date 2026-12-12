-- PROFILE: cyborg
-- DEVICE: cyborg
--
-- |   _   |   P   |   R   |   M   |   I   |       |   T   |       |       |
-- |===============================================================================
-- #5#     |   u   |   i   |   o   |   p   |       |       |
-- #4#     |   q   |   y   |   t   |   5   |       |       |
-- #3# 0   |   1   |   2   |   3   |   4   |   r   |   bs  |   =   |  tab  |  esc
-- #2#     |  lctr | lshft |  spc  |   e   |       |       |
-- #1#     |  lalt |   z   |   x   |   m   |       |       |

return {
  virtual_devices = {
    keyboard = true,
    mouse    = false,
    joystick = false,
    gamepad  = false,
  },
  mappings = {
    cyborg = {
      -- Pinkie
      pe = btn_to_btn(key("KEY_0")),
      p5 = btn_to_btn(key("KEY_U")),
      p4 = btn_to_btn(key("KEY_Q")),
      p3 = btn_to_btn(key("KEY_1")),
      p2 = btn_to_btn(key("KEY_LEFTCTRL")),
      p1 = btn_to_btn(key("KEY_LEFTALT")),

      -- Ring
      r5 = btn_to_btn(key("KEY_I")),
      r4 = btn_to_btn(key("KEY_Y")),
      r3 = btn_to_btn(key("KEY_2")),
      r2 = btn_to_btn(key("KEY_LEFTSHIFT")),
      r1 = btn_to_btn(key("KEY_Z")),

      -- Middle
      m5 = btn_to_btn(key("KEY_O")),
      m4 = btn_to_btn(key("KEY_T")),
      m3 = btn_to_btn(key("KEY_3")),
      m2 = btn_to_btn(key("KEY_SPACE")),
      m1 = btn_to_btn(key("KEY_X")),

      -- Index
      i5 = btn_to_btn(key("KEY_P")),
      i4 = btn_to_btn(key("KEY_5")),
      i3 = btn_to_btn(key("KEY_4")),
      i2 = btn_to_btn(key("KEY_E")),
      i1 = btn_to_btn(key("KEY_M")),
      ie = btn_to_btn(key("KEY_R")),

      -- Thumb
      t4 = btn_to_btn(key("KEY_BACKSPACE")),
      t3 = btn_to_btn(key("KEY_EQUAL")),
      t2 = btn_to_btn(key("KEY_TAB")),
      t1 = btn_to_btn(key("KEY_ESC")),
    },
  },
}
