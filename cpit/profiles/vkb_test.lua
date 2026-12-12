-- Live evtest verification profile for VKBsim Gladiator EVO R.
-- Activate with: `cpit profile vkb_test`
-- Inspect output with: `evtest` -> select "CPit V-Joystick" (or "CPit V-Keyboard")

return {
  virtual_devices = {
    joystick = true,
    gamepad  = false,
    keyboard = true,
    mouse    = false,
  },
  mappings = {
    vkb_right = {
      -- Main stick axes (with slight deadzone + curve on X/Y, linear on twist/ministick)
      x     = axis_to_axis({ out = joy_axis("ABS_X"), deadzone = 0.03, outer_deadzone = 0.98, curve = 1.6 }),
      y     = axis_to_axis({ out = joy_axis("ABS_Y"), deadzone = 0.03, outer_deadzone = 0.98, curve = 1.6 }),
      twist = axis_to_axis({ out = joy_axis("ABS_RZ"), deadzone = 0.05 }),
      rx    = axis_to_axis({ out = joy_axis("ABS_RX"), deadzone = 0.05 }),
      ry    = axis_to_axis({ out = joy_axis("ABS_RY"), deadzone = 0.05 }),
      hat0x = axis_to_axis({ out = joy_axis("ABS_HAT0X"), out_min = -1, out_max = 1 }),
      hat0y = axis_to_axis({ out = joy_axis("ABS_HAT0Y"), out_min = -1, out_max = 1 }),

      -- Triggers & grip buttons -> V-Joystick buttons 1..8
      t1a   = btn_to_btn(joy_btn(1)),
      t1b   = btn_to_btn(joy_btn(2)),
      t2a   = btn_to_btn(joy_btn(3)),
      t2b   = btn_to_btn(joy_btn(4)),
      i1    = btn_to_btn(joy_btn(5)),
      p1    = shift("sniper"), -- Hold pinky button for high-precision curve (curve = 3.0)
      th1   = btn_to_btn(joy_btn(7)),
      th2   = toggle({ name = "test_toggle", out = joy_btn(8) }),
      hat0c = btn_to_btn(joy_btn(9)),

      -- Hat1 -> V-Joystick buttons 10..14
      hat1u = btn_to_btn(joy_btn(10)),
      hat1r = btn_to_btn(joy_btn(11)),
      hat1d = btn_to_btn(joy_btn(12)),
      hat1l = btn_to_btn(joy_btn(13)),
      hat1c = btn_to_btn(joy_btn(14)),

      -- Hat2 -> V-Joystick buttons 15..18 (exercises raw KEY(300) / KEY(301) too!)
      hat2u = btn_to_btn(joy_btn(15)),
      hat2r = btn_to_btn(joy_btn(16)),
      hat2d = btn_to_btn(joy_btn(17)),
      hat2l = btn_to_btn(joy_btn(18)),

      -- Base buttons -> V-Keyboard (F1 = Space, F2 = 50ms pulse R, F3 = TODO placeholder)
      f1    = btn_to_btn(key("KEY_SPACE")),
      f2    = pulse({ out = key("KEY_R"), duration_ms = 50 }),
      f3    = todo("Test Placeholder Button"),
    },
  },
  layers = {
    sniper = {
      vkb_right = {
        x = axis_to_axis({ out = joy_axis("ABS_X"), deadzone = 0.03, outer_deadzone = 0.98, curve = 3.0 }),
        y = axis_to_axis({ out = joy_axis("ABS_Y"), deadzone = 0.03, outer_deadzone = 0.98, curve = 3.0 }),
      },
    },
  },
}
