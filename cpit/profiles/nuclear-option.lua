-- PROFILE: nuclear-option (Steam App ID: 2168680)
-- DEVICES: vkb_right, orion2, tlcm
-- OUTPUT:  CPit V-Joystick + CPit V-Keyboard
-- Steam Launch Options: PULSE_SINK=stereo_upmix $HOME/bin/cpit launch -- %command%

return {
	steam_app_id = 2168680,
	virtual_devices = {
		joystick = true,
		gamepad = false,
		keyboard = true,
		mouse = false,
	},

	maps = {
		-- =================================
		-- 1. FLIGHT AXES
		-- =================================
		map("Roll", {
			from = "vkb_right.x",
			to = axis_to_axis({ out = joy_axis("ABS_X") }),
		}),
		map("Pitch", {
			from = "vkb_right.y",
			to = axis_to_axis({ out = joy_axis("ABS_Y"), invert = true }),
		}),
		map("Yaw Rudder", {
			neg = "tlcm.left",
			pos = "tlcm.right",
			to = combined_axis({ out = joy_axis("ABS_WHEEL"), invert = true, deadzone = 0.02 }),
		}),
		map("Throttle", {
			from = "orion2.thr_r",
			to = axis_to_axis({
				out = joy_axis("ABS_GAS"),
				invert = true,
				points = { { -1.0, -1.0 }, { -0.992, -1.0 }, { 1.0, 1.0 } }, -- 0.4% idle snap
			}),
		}),
		map("Analog Wheel Brake", { to = key("KEY_B"), note = "tlcm.brake" }),

		-- VTOL Nozzles (Master Safe switches 90 deg hover detent between 110 deg & 120 deg)
		map("VTOL 110 Mode", { from = "orion2.master_safe_up", to = shift("vtol_110") }),
		map("VTOL 120 Mode", { from = "orion2.master_safe_down", to = shift("vtol_120") }),
		map("VTOL Nozzles (Default 110 deg)", {
			from = "orion2.dial",
			to = axis_to_axis({
				out = joy_axis("ABS_RUDDER"),
				points = { { -1.0, 1.0 }, { 0.0, 0.264 }, { 1.0, 0.0 } },
			}),
		}),
		map("VTOL Nozzles (110 deg Layer)", {
			layer = "vtol_110",
			from = "orion2.dial",
			to = axis_to_axis({
				out = joy_axis("ABS_RUDDER"),
				points = { { -1.0, 1.0 }, { 0.0, 0.264 }, { 1.0, 0.0 } },
			}),
		}),
		map("VTOL Nozzles (120 deg Layer)", {
			layer = "vtol_120",
			from = "orion2.dial",
			to = axis_to_axis({
				out = joy_axis("ABS_RUDDER"),
				points = { { -1.0, 1.0 }, { 0.0, 0.325 }, { 1.0, 0.0 } },
			}),
		}),
		map("VTOL Nozzles Digital Step", {
			from = "orion2.m_axis",
			to = {
				axis_to_btn({ threshold = 0.5, direction = "negative", out = joy_btn("BTN_TRIGGER_HAPPY15") }),
				axis_to_btn({ threshold = 0.5, direction = "positive", out = joy_btn("BTN_TRIGGER_HAPPY16") }),
			},
		}),
		map("Axis Modifier", { to = joy_btn("BTN_TRIGGER_HAPPY1") }),

		-- =================================
		-- 2. WEAPONS & COUNTERMEASURES
		-- =================================
		map("Fire Single (Stage 1)", {
			from = "vkb_right.t1a",
			to = pulse({ out = key("KEY_SPACE"), duration_ms = 50 }),
		}),
		map("Fire Salvo (Stage 2)", { from = "vkb_right.t1b", to = joy_btn(1) }),
		map("Target Select", { from = "vkb_right.p1", to = key("KEY_ENTER") }),
		map("Target Cancel", { from = "vkb_right.t2b", to = key("KEY_BACKSPACE") }),
		map("Next Weapon", { from = "vkb_right.hat1r", to = key("KEY_TAB") }),
		map("Previous Weapon", { from = "vkb_right.hat1l", to = key("KEY_P") }),
		map("Open Weapon Wheel", { to = joy_btn("BTN_TRIGGER_HAPPY3") }),
		map("Link Guns", { to = joy_btn("BTN_TRIGGER_HAPPY4") }),
		map("Deploy Countermeasures", { from = "orion2.t2_push", to = key("KEY_X") }),
		map("Next Countermeasure", { from = "orion2.t2_up", to = key("KEY_V") }),
		map("Toggle Turret Control", { to = joy_btn("BTN_TRIGGER_HAPPY5") }),

		-- =================================
		-- 3. AIRCRAFT SYSTEMS
		-- =================================
		map("Activate Brake", { from = { "orion2.t2_down", "orion2.t3_forward" }, to = key("KEY_B") }),
		map("Toggle Landing Gear", { from = "orion2.t3_back", to = key("KEY_G") }),
		map("Toggle Flight Assist", { to = key("KEY_F") }),
		map("Toggle Radar", { to = key("KEY_R") }),
		map("Toggle Night Vision", { to = key("KEY_N") }),
		map("Toggle Navigation Lights", { to = joy_btn("BTN_TRIGGER_HAPPY6") }),
		map("Toggle Engine", { from = "orion2.eng_dis", to = joy_btn("BTN_TRIGGER_HAPPY7") }),
		map("Eject", { from = "orion2.jett", to = joy_btn("BTN_TRIGGER_HAPPY8") }),

		-- =================================
		-- 4. CAMERA, VIEW & TACTICAL MAP
		-- =================================
		map("Pan View", { from = "vkb_right.rx", to = axis_to_axis({ out = joy_axis("ABS_RX") }) }),
		map("Tilt View", { from = "vkb_right.ry", to = axis_to_axis({ out = joy_axis("ABS_RY"), invert = true }) }),
		map("Slew X (Orion2)", { from = "orion2.i_x", to = axis_to_axis({ out = joy_axis("ABS_Z"), deadzone = 0.05 }) }),
		map("Slew Y (Orion2)", { from = "orion2.i_y", to = axis_to_axis({ out = joy_axis("ABS_RZ"), deadzone = 0.05 }) }),
		map(
			"POV Hat X",
			{ from = "vkb_right.hat0x", to = axis_to_axis({ out = joy_axis("ABS_HAT0X"), out_min = -1, out_max = 1 }) }
		),
		map(
			"POV Hat Y",
			{ from = "vkb_right.hat0y", to = axis_to_axis({ out = joy_axis("ABS_HAT0Y"), out_min = -1, out_max = 1 }) }
		),
		map("Center View", { from = "vkb_right.hat0c", to = key("KEY_KP5") }),
		map("Toggle Tactical Map", { to = key("KEY_M") }),
		map("Switch View", { to = key("KEY_L") }),
		map("Free Look", { to = joy_btn("BTN_TRIGGER_HAPPY9") }),
		map("FOV Increase", { to = key("KEY_PAGEUP") }),
		map("FOV Decrease", { to = key("KEY_PAGEDOWN") }),
		map("Camera Jump / Jump Map", { to = joy_btn("BTN_TRIGGER_HAPPY10") }),
		map("Open Radial Menu", { to = joy_btn("BTN_TRIGGER_HAPPY11") }),
		map("Look At Target", { to = joy_btn("BTN_TRIGGER_HAPPY12") }),
		map("Look At Enemy Aircraft", { to = joy_btn("BTN_TRIGGER_HAPPY13") }),
		map("Jump to Enemy Aircraft", { to = joy_btn("BTN_TRIGGER_HAPPY14") }),

		-- =================================
		-- 5. SESSION & UTILITY
		-- =================================
		map("Pause", { to = key("KEY_ESC") }),
		map("Toggle Slow Motion", { to = key("KEY_COMMA") }),
		map("Open Chat", { to = key("KEY_T") }),
	},
}
