-- PROFILE: nuclear-option (Steam App ID: 2168680)
-- DEVICES: vkb_right, orion2, tlcm
-- OUTPUT:  CPit V-Joystick + CPit V-Keyboard
-- Steam Launch Options: cpit launch -- %command%

return {
  steam_app_id = 2168680,
  virtual_devices = {
    joystick = true,
    gamepad  = false,
    keyboard = true,
    mouse    = false,
  },
  mappings = {
    vkb_right = {
      -- Flight Axes: Roll (X) & Pitch (Y inverted)
      x = axis_to_axis({ out = joy_axis("ABS_X") }),
      y = axis_to_axis({ out = joy_axis("ABS_Y"), invert = true }),

      -- Weapons: Stage 1 (50ms pulse Space) & Stage 2 (continuous hold joy_btn 1)
      t1a   = pulse({ out = key("KEY_SPACE"), duration_ms = 50 }),
      t1b   = btn_to_btn(joy_btn(1)),
      p1    = btn_to_btn(key("KEY_ENTER")),     -- Target Select
      t2b   = btn_to_btn(key("KEY_BACKSPACE")), -- Target Cancel
      hat1r = btn_to_btn(key("KEY_TAB")),       -- Next Weapon
      hat1l = btn_to_btn(key("KEY_P")),         -- Previous Weapon

      -- Camera & View
      rx    = axis_to_axis({ out = joy_axis("ABS_RX") }),
      ry    = axis_to_axis({ out = joy_axis("ABS_RY"), invert = true }),
      hat0x = axis_to_axis({ out = joy_axis("ABS_HAT0X"), out_min = -1, out_max = 1 }),
      hat0y = axis_to_axis({ out = joy_axis("ABS_HAT0Y"), out_min = -1, out_max = 1 }),
      hat0c = btn_to_btn(key("KEY_KP5")), -- Center View
    },

    orion2 = {
      -- Right Throttle (inverted, 0.4% bottom deadzone so idle snaps cleanly to -1.0)
      thr_r = axis_to_axis({
        out = joy_axis("ABS_THROTTLE"),
        invert = true,
        points = { { -1.0, -1.0 }, { -0.992, -1.0 }, { 1.0, 1.0 } },
      }),

      -- VTOL Nozzles / Tilt (matches molten-gamepad axis_curve_switch(abs_rudder, 1.0, 0.264, 0.325, 0.0)):
      --   Base / Master Safe UP   -> 110 deg VTOL (x=-1 -> 1.0, center detent x=0 -> 0.264, x=1 -> 0.0)
      --   Master Safe DOWN        -> 120 deg VTOL (x=-1 -> 1.0, center detent x=0 -> 0.325, x=1 -> 0.0)
      master_safe_up   = shift("vtol_110"),
      master_safe_down = shift("vtol_120"),
      dial             = axis_to_axis({
        out = joy_axis("ABS_RUDDER"),
        points = { { -1.0, 1.0 }, { 0.0, 0.264 }, { 1.0, 0.0 } },
      }),

      -- Middle finger axis -> dual digital buttons
      m_axis = {
        axis_to_btn({ threshold = 0.5, direction = "negative", out = joy_btn("BTN_TRIGGER_HAPPY15") }),
        axis_to_btn({ threshold = 0.5, direction = "positive", out = joy_btn("BTN_TRIGGER_HAPPY16") }),
      },

      -- Countermeasures
      t2_push = btn_to_btn(key("KEY_X")), -- Deploy Countermeasures (Flares / Jammer)
      t2_up   = btn_to_btn(key("KEY_V")), -- Next Countermeasure

      -- Aircraft Systems
      t2_down    = btn_to_btn(key("KEY_B")),                -- Activate Brake
      t3_forward = btn_to_btn(key("KEY_B")),                -- Activate Brake
      t3_back    = btn_to_btn(key("KEY_G")),                -- Toggle Landing Gear
      eng_dis    = btn_to_btn(joy_btn("BTN_TRIGGER_HAPPY7")), -- Toggle Engine
      jett       = btn_to_btn(joy_btn("BTN_TRIGGER_HAPPY8")), -- Eject
    },

    tlcm = {
      -- Dual-pedal combined rudder (inverted to match Nuclear Option yaw direction)
      combined_axis({
        neg = "left",
        pos = "right",
        out = joy_axis("ABS_RZ"),
        invert = true,
        deadzone = 0.02,
      }),
      brake = todo("Analog Brake Axis", { out = key("KEY_B") }),
    },
  },

  layers = {
    -- Master Safe UP -> 110 deg VTOL (center detent 90 deg = 0.264)
    vtol_110 = {
      orion2 = {
        dial = axis_to_axis({
          out = joy_axis("ABS_RUDDER"),
          points = { { -1.0, 1.0 }, { 0.0, 0.264 }, { 1.0, 0.0 } },
        }),
      },
    },
    -- Master Safe DOWN -> 120 deg VTOL (center detent 90 deg = 0.325)
    vtol_120 = {
      orion2 = {
        dial = axis_to_axis({
          out = joy_axis("ABS_RUDDER"),
          points = { { -1.0, 1.0 }, { 0.0, 0.325 }, { 1.0, 0.0 } },
        }),
      },
    },
  },

  -- Action inventory from moltengamepad/profiles/nuclear-option (run `cpit todo nuclear-option`)
  unmapped = {
    todo("Axis Modifier", { out = joy_btn("BTN_TRIGGER_HAPPY1") }),
    todo("Open Weapon Wheel", { out = joy_btn("BTN_TRIGGER_HAPPY3") }),
    todo("Link Guns", { out = joy_btn("BTN_TRIGGER_HAPPY4") }),
    todo("Toggle Turret Control", { out = joy_btn("BTN_TRIGGER_HAPPY5") }),
    todo("Toggle Flight Assist", { out = key("KEY_F") }),
    todo("Toggle Radar", { out = key("KEY_R") }),
    todo("Toggle Night Vision", { out = key("KEY_N") }),
    todo("Toggle Navigation Lights", { out = joy_btn("BTN_TRIGGER_HAPPY6") }),
    todo("Toggle Tactical Map", { out = key("KEY_M") }),
    todo("Switch View", { out = key("KEY_L") }),
    todo("Free Look", { out = joy_btn("BTN_TRIGGER_HAPPY9") }),
    todo("FOV Increase", { out = key("KEY_PAGEUP") }),
    todo("FOV Decrease", { out = key("KEY_PAGEDOWN") }),
    todo("Camera Jump / Jump Map", { out = joy_btn("BTN_TRIGGER_HAPPY10") }),
    todo("Open Radial Menu", { out = joy_btn("BTN_TRIGGER_HAPPY11") }),
    todo("Look At Target", { out = joy_btn("BTN_TRIGGER_HAPPY12") }),
    todo("Look At Enemy Aircraft", { out = joy_btn("BTN_TRIGGER_HAPPY13") }),
    todo("Jump to Enemy Aircraft", { out = joy_btn("BTN_TRIGGER_HAPPY14") }),
    todo("Pause", { out = key("KEY_ESC") }),
    todo("Toggle Slow Motion", { out = key("KEY_COMMA") }),
    todo("Open Chat", { out = key("KEY_T") }),
  },
}
