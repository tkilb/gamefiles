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

	actions = {
		-- =================================
		-- 1. FLIGHT AXES
		-- =================================
		action("Roll", {
			from = "vkb_right.x",
			to = axis_to_axis({ out = joy_axis("ABS_X") }),
		}),
		action("Pitch", {
			from = "vkb_right.y",
			to = axis_to_axis({ out = joy_axis("ABS_Y"), invert = true }),
		}),
		action("Yaw Rudder", {
			neg = "tlcm.left",
			pos = "tlcm.right",
			to = combined_axis({ out = joy_axis("ABS_RZ"), invert = true, deadzone = 0.02 }),
		}),
		action("Throttle", {
			from = "orion2.thr_r",
			to = axis_to_axis({
				out = joy_axis("ABS_THROTTLE"),
				invert = true,
				points = { { -1.0, -1.0 }, { -0.992, -1.0 }, { 1.0, 1.0 } }, -- 0.4% idle snap
			}),
		}),
		action("Analog Wheel Brake", { to = key("KEY_B"), note = "tlcm.brake" }),

		-- VTOL Nozzles (Master Safe switches 90 deg hover detent between 110 deg & 120 deg)
		action("VTOL 110 Mode", { from = "orion2.master_safe_up", to = shift("vtol_110") }),
		action("VTOL 120 Mode", { from = "orion2.master_safe_down", to = shift("vtol_120") }),
		action("VTOL Nozzles (Default 110 deg)", {
			from = "orion2.dial",
			to = axis_to_axis({
				out = joy_axis("ABS_RUDDER"),
				points = { { -1.0, 1.0 }, { 0.0, 0.264 }, { 1.0, 0.0 } },
			}),
		}),
		action("VTOL Nozzles (110 deg Layer)", {
			layer = "vtol_110",
			from = "orion2.dial",
			to = axis_to_axis({
				out = joy_axis("ABS_RUDDER"),
				points = { { -1.0, 1.0 }, { 0.0, 0.264 }, { 1.0, 0.0 } },
			}),
		}),
		action("VTOL Nozzles (120 deg Layer)", {
			layer = "vtol_120",
			from = "orion2.dial",
			to = axis_to_axis({
				out = joy_axis("ABS_RUDDER"),
				points = { { -1.0, 1.0 }, { 0.0, 0.325 }, { 1.0, 0.0 } },
			}),
		}),
		action("VTOL Nozzles Digital Step", {
			from = "orion2.m_axis",
			to = {
				axis_to_btn({ threshold = 0.5, direction = "negative", out = joy_btn("BTN_TRIGGER_HAPPY15") }),
				axis_to_btn({ threshold = 0.5, direction = "positive", out = joy_btn("BTN_TRIGGER_HAPPY16") }),
			},
		}),
		action("Axis Modifier", { to = joy_btn("BTN_TRIGGER_HAPPY1") }),

		-- =================================
		-- 2. WEAPONS & COUNTERMEASURES
		-- =================================
		action("Fire Single (Stage 1)", {
			from = "vkb_right.t1a",
			to = pulse({ out = key("KEY_SPACE"), duration_ms = 50 }),
		}),
		action("Fire Salvo (Stage 2)", { from = "vkb_right.t1b", to = joy_btn(1) }),
		action("Target Select", { from = "vkb_right.p1", to = key("KEY_ENTER") }),
		action("Target Cancel", { from = "vkb_right.t2b", to = key("KEY_BACKSPACE") }),
		action("Next Weapon", { from = "vkb_right.hat1r", to = key("KEY_TAB") }),
		action("Previous Weapon", { from = "vkb_right.hat1l", to = key("KEY_P") }),
		action("Open Weapon Wheel", { to = joy_btn("BTN_TRIGGER_HAPPY3") }),
		action("Link Guns", { to = joy_btn("BTN_TRIGGER_HAPPY4") }),
		action("Deploy Countermeasures", { from = "orion2.t2_push", to = key("KEY_X") }),
		action("Next Countermeasure", { from = "orion2.t2_up", to = key("KEY_V") }),
		action("Toggle Turret Control", { to = joy_btn("BTN_TRIGGER_HAPPY5") }),

		-- =================================
		-- 3. AIRCRAFT SYSTEMS
		-- =================================
		action("Activate Brake", { from = { "orion2.t2_down", "orion2.t3_forward" }, to = key("KEY_B") }),
		action("Toggle Landing Gear", { from = "orion2.t3_back", to = key("KEY_G") }),
		action("Toggle Flight Assist", { to = key("KEY_F") }),
		action("Toggle Radar", { to = key("KEY_R") }),
		action("Toggle Night Vision", { to = key("KEY_N") }),
		action("Toggle Navigation Lights", { to = joy_btn("BTN_TRIGGER_HAPPY6") }),
		action("Toggle Engine", { from = "orion2.eng_dis", to = joy_btn("BTN_TRIGGER_HAPPY7") }),
		action("Eject", { from = "orion2.jett", to = joy_btn("BTN_TRIGGER_HAPPY8") }),

		-- =================================
		-- 4. CAMERA, VIEW & TACTICAL MAP
		-- =================================
		action("Pan View", { from = "vkb_right.rx", to = axis_to_axis({ out = joy_axis("ABS_RX") }) }),
		action("Tilt View", { from = "vkb_right.ry", to = axis_to_axis({ out = joy_axis("ABS_RY"), invert = true }) }),
		action(
			"POV Hat X",
			{ from = "vkb_right.hat0x", to = axis_to_axis({ out = joy_axis("ABS_HAT0X"), out_min = -1, out_max = 1 }) }
		),
		action(
			"POV Hat Y",
			{ from = "vkb_right.hat0y", to = axis_to_axis({ out = joy_axis("ABS_HAT0Y"), out_min = -1, out_max = 1 }) }
		),
		action("Center View", { from = "vkb_right.hat0c", to = key("KEY_KP5") }),
		action("Toggle Tactical Map", { to = key("KEY_M") }),
		action("Switch View", { to = key("KEY_L") }),
		action("Free Look", { to = joy_btn("BTN_TRIGGER_HAPPY9") }),
		action("FOV Increase", { to = key("KEY_PAGEUP") }),
		action("FOV Decrease", { to = key("KEY_PAGEDOWN") }),
		action("Camera Jump / Jump Map", { to = joy_btn("BTN_TRIGGER_HAPPY10") }),
		action("Open Radial Menu", { to = joy_btn("BTN_TRIGGER_HAPPY11") }),
		action("Look At Target", { to = joy_btn("BTN_TRIGGER_HAPPY12") }),
		action("Look At Enemy Aircraft", { to = joy_btn("BTN_TRIGGER_HAPPY13") }),
		action("Jump to Enemy Aircraft", { to = joy_btn("BTN_TRIGGER_HAPPY14") }),

		-- =================================
		-- 5. SESSION & UTILITY
		-- =================================
		action("Pause", { to = key("KEY_ESC") }),
		action("Toggle Slow Motion", { to = key("KEY_COMMA") }),
		action("Open Chat", { to = key("KEY_T") }),
	},
}
