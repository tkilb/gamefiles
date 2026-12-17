# MW5: Mercenaries — CPit V-Joystick Calibration Log

Tracking axis calibration and `HOTASMappings.Remap` behavior under Proton with `CPit V-Joystick`.

## Environment & Device Identity
- **Virtual Device:** `CPit V-Joystick` (`VID: 0x1D6B`, `PID: 0xC003`, `BUS_USB`)
- **Kernel `evdev` verified range:** `ABS_X/Y/Z/RZ` = `min=-32767`, `max=32767`, `val=0` at rest
- **Steam Launch Options:** `$HOME/bin/cpit launch -- %command%`
- **Steam Input:** Disabled (per-game override)
- **CPit Profile:** `~/.gamefiles/cpit/profiles/mw5.yaml`
- **MW5 Remap File:** `~/.gamefiles/mw5-mercs/SavedHOTAS/HOTASMappings.Remap` (symlinked into Proton prefix)

## Target Axis Map
| Physical Input | CPit Axis | MW5 `InAxis` | MW5 `OutAxis` | Function |
| :--- | :--- | :--- | :--- | :--- |
| `vkb_right.x` | `joy_axis:ABS_X` | `HOTAS_XAxis` | `Joystick_Axis1` | Torso Horizontal |
| `vkb_right.y` | `joy_axis:ABS_Y` | `HOTAS_YAxis` | `Joystick_Axis2` | Torso Vertical |
| `vkb_left.x` | `joy_axis:ABS_RZ` | `HOTAS_RZAxis` | `Joystick_Axis3` | Leg Turn |
| `tlcm.brake` (`neg`) + `tlcm.gas` (`pos`) | `joy_axis:ABS_Z` | `HOTAS_ZAxis` | `Throttle_Axis1` | Throttle |

---

## Test Runs — `HOTAS_XAxis` (`vkb_right.x` → `Joystick_Axis1`)

### Test #1 — Baseline (`Offset=-0.5`)
- **Date:** 2026-12-17
- **`mw5.yaml`:** `vkb_right.x` → `joy_axis:ABS_X`, `invert: false`, `deadzone: 0.02`
- **`HOTASMappings.Remap`:** `Invert=FALSE, Offset=-0.5, DeadZoneMin=-0.05, DeadZoneMax=0.05, MapToDeadZone=TRUE`
- **Result:**
  - MW5 detected `CPit V-Joystick`.
  - At neutral: torso twisted **left**.
  - Pulling right: did nothing (stayed pegged left).
  - Pulling left: crossed zero and twisted **right**.
  - On release: twisted **left** again.
- **Takeaway:** Axis is inverted relative to stick direction, AND neutral evaluated negative (`< 0`), meaning `Offset=-0.5` is too negative (raw neutral `< 0.5`).

### Test #2 — Zero Offset (`Offset=0.0`) + CPit Invert
- **Date:** 2026-12-17
- **`mw5.yaml`:** `vkb_right.x` → `joy_axis:ABS_X`, `invert: true`, `deadzone: 0.02`
- **`HOTASMappings.Remap`:** `Invert=FALSE, Offset=0.0, DeadZoneMin=-0.05, DeadZoneMax=0.05, MapToDeadZone=TRUE`
- **Result:**
  - At neutral: torso hugged **hard right**.
  - Full X-axis travel: **unable to twist left in any way**.
- **Takeaway:** Raw value from Wine/DirectInput is strictly `>= 0` (never negative), and neutral is strictly between `0.0` and `0.5`. Kernel `evdev` confirmed `CPit V-Joystick` `ABS_X` is `val=0` (`-32767..32767`).

### Test #3 — Binary Search Midpoint (`Offset=-0.25`, `MapToDeadZone=FALSE`)
- **Date:** 2026-12-17
- **`mw5.yaml`:** `vkb_right.x` → `joy_axis:ABS_X`, `invert: true`, `deadzone: 0.02`
- **`HOTASMappings.Remap`:** `Invert=FALSE, Offset=-0.25, DeadZoneMin=-0.05, DeadZoneMax=0.05, MapToDeadZone=FALSE`
- **Result:**
  - Appears to twist both ways now, very close to center, but slight drift/uncertainty at neutral.
- **Takeaway:** `-0.25` is right in the ballpark of the true neutral (likely near `-0.20`..`-0.25`, matching historical `HOTASMappings.Remap2` `-0.201`). Testing a 10% deadzone next to confirm clean left/right control and spot which side it drifts toward.

### Test #4 — 10% Deadzone (`Offset=-0.25`, `DeadZone=±0.10`)
- **Date:** 2026-12-17
- **`mw5.yaml`:** `vkb_right.x` → `joy_axis:ABS_X`, `invert: true`, `deadzone: 0.02`
- **`HOTASMappings.Remap`:** `Invert=FALSE, Offset=-0.25, DeadZoneMin=-0.10, DeadZoneMax=0.10, MapToDeadZone=FALSE`
- **Result:**
  - Still jumps hard left/right on the smallest nudge around center, with a left bias at neutral.
  - Hard pull left causes the mech to twist right.
- **Root Cause Identified:** Signed-to-unsigned 16-bit integer wraparound! `CPit V-Joystick` uses `-32767..32767` (center `0`), which UE4 RawInput under Wine reads as unsigned `0..65535`: `0` → `0.0`, `-1` → `65535` (`1.0`), `-32767` → `32769` (`0.5`). Crossing `0` jumps instantaneously between `0.0` and `1.0`.

### Test #5 — Unsigned Output Range (`out_min: 0, out_max: 32767`, live hot-reload)
- **Date:** 2026-12-17
- **`mw5.yaml`:** `vkb_right.x` → `joy_axis:ABS_X`, `invert: false`, `deadzone: 0.02`, `out_min: 0`, `out_max: 32767`
- **`HOTASMappings.Remap`:** `Invert=FALSE, Offset=-0.25, DeadZoneMin=-0.10, DeadZoneMax=0.10, MapToDeadZone=FALSE` (unchanged; `16384 / 65535 = 0.25` aligns directly with `Offset=-0.25`)
- **Result:** **PASS!** Clean center and smooth twisting with zero wraparound. Confirmed full range/speed compared against mouse.

---

## Test Runs — All 4 Axes (`out_min: 0, out_max: 32767` + `Offset=-0.25`)

### Test #6 — Rollout to All 4 Axes (`DeadZone=±0.01`)
- **Date:** 2026-12-17
- **`mw5.yaml`:** All 4 axes (`vkb_right.x`, `vkb_right.y`, `vkb_left.x`, `tlcm.brake`/`tlcm.gas`) set to `out_min: 0, out_max: 32767`, `deadzone: 0.02`.
- **`HOTASMappings.Remap`:** All 4 axes set to `Invert=FALSE, Offset=-0.25, DeadZoneMin=-0.01, DeadZoneMax=0.01, MapToDeadZone=FALSE` (letting `cpit` own real deadzones & curves).
- **Result:**
  - `vkb_right` X (`JOYSTICK AXIS 1`) and Y (`JOYSTICK AXIS 2`): **PASS (flawless)** — 100% linear, clean center, no wraparound, full range/speed.
  - `vkb_left` X (`JOYSTICK AXIS 3`): **PASS** after adding `invert: true` in `mw5.yaml`.
  - `tlcm` throttle (`THROTTLE AXIS 1`): Fixed `tlcm.yaml` (`gas: ABS_X`, `clutch: ABS_Y`, `brake: ABS_Z`). Direction worked cleanly, but capped at **50% forward / 50% reverse** because `0..32767` only uses half of unsigned 16-bit (`0..65535`).

### Test #7 — Root-Cause Fix Attempt 1: `joystick_axis_range: unsigned` (`0..65535`)
- **Date:** 2026-12-17
- **Result:** **FAIL** — every axis pegged positive (max throttle, turning right, twisting right) at neutral (`val=32768` = `0x8000`, sets bit 15 sign bit in Wine/HID).

### Test #8 — Root-Cause Fix Attempt 2: `joystick_axis_range: unsigned` (`0..32767`, center `16384`, vJoy range)
- **Date:** 2026-12-17
- **Result:** **FAIL** — X-axis stuck right across full range.
- **Root Cause Confirmed:** Wine `winebus.sys` always rescales any Linux `uinput` `[min..max]` to signed 16-bit `[-32768..+32767]`, regardless of declared `uinput` bounds. Keeping `out_min: 0, out_max: 32767` on a signed `-32767..32767` V-Joystick stays in the upper half (`50%..100%` -> `0.0..0.5`), completely avoiding wraparound.

### Test #9 — Signed V-Joystick (`out_min: 0, out_max: 32767`) + `Offset=-0.25` + `Scale=2.0` on Throttle & Legs
- **Date:** 2026-12-17
- **`mw5.yaml`:** Standard signed V-Joystick with `out_min: 0, out_max: 32767`, `deadzone: 0.02` on all 4 axes (`vkb_left.x` `invert: true`).
- **`HOTASMappings.Remap`:** All 4 axes at `Invert=FALSE, Offset=-0.25, DeadZoneMin=-0.01, DeadZoneMax=0.01, MapToDeadZone=FALSE`.
- **`GameUserSettings.ini`:** `JoystickThrottle` `Scale=2.000000`, `JoystickLegRotation` `Scale=2.000000`.
- **Result:**
  - `tlcm` throttle (`THROTTLE AXIS 1`, `Scale=2.000000`): **PASS (perfect)** — 0% at rest, 100% forward, 100% reverse.
  - `vkb_right` X (`JOYSTICK AXIS 1`, `Scale=3.000000`): **PASS**
  - `vkb_right` Y (`JOYSTICK AXIS 2`, `Scale=2.000000`): **PASS**
  - `vkb_left` X (`JOYSTICK AXIS 3`, `Scale=2.000000`, `invert: true`): **PASS**

---

## Final Working Recipe (Summary)
1. **`cpit` (`~/.gamefiles/cpit/profiles/mw5.yaml`):** Standard signed `CPit V-Joystick` (`-32767..32767`), with `out_min: 0, out_max: 32767` on all 4 axes (`deadzone: 0.02`, 100% linear; `vkb_left.x` has `invert: true`).
2. **`HOTASMappings.Remap` (`~/.gamefiles/mw5-mercs/SavedHOTAS/HOTASMappings.Remap`):** `CPit V-Joystick` (`VID: 0x1D6B`, `PID: 0xC003`), all 4 axes `Invert=FALSE, Offset=-0.25, DeadZoneMin=-0.01, DeadZoneMax=0.01, MapToDeadZone=FALSE`.
3. **`GameUserSettings.ini`:** `JoystickThrottle` `Scale=2.000000` (and `JoystickLegRotation` `Scale=2.000000`, `JoystickLookVertical` `Scale=2.000000`, `JoystickLookHorizontal` `Scale=3.000000`).
4. **Steam:** Launch Options `$HOME/bin/cpit launch -- %command%`, Steam Input **Disabled** per-game.
