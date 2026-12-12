# CPit Local Config Authoring Guidelines (`AGENTS.md`)

These conventions apply to the personal CPit YAML configs in this directory (`~/.gamefiles/cpit/`, symlinked to `~/.config/cpit/`).

## Preferred Field Ordering in `maps:`
YAML does not require a specific key order, but keep entries consistent using these two layouts:

1. **Block style** (sim / multi-line profiles such as `nuclear-option.yaml` and `mw5.yaml`):
   Order keys as: **`name`, `note`, `layer`, `from` (or `neg`/`pos` or `x`/`y`), `to`**
   ```yaml
   - name: VTOL Nozzles (120 deg Layer)
     note: optional reminder
     layer: vtol_120
     from: orion2.dial
     to:
       axis_to_axis:
         out: joy_axis:ABS_RUDDER
         points: [[-1.0, 1.0], [0.0, 0.325], [1.0, 0.0]]
   ```

2. **Inline flow style** (compact 1:1 keypad profiles such as `cyborg.yaml` or `helldivers-2.yaml`):
   Put **`from`, `to` first** and optional **`name` at the end** so columns stay flush:
   ```yaml
   - { from: cyborg.p4, to: key:KEY_X }
   - { from: cyborg.p3, to: key:KEY_F, name: Melee }
   ```

## Schema Quick Reference
- **`name`** is always optional.
- **Unmapped / TODO placeholders**: Omit `from` (inventory placeholder) or omit `to` (inline placeholder). Run `cpit todo [profile]` to inspect pending entries.
- **Output target strings**:
  - `key:KEY_*`, `mouse_btn:BTN_*`, `mouse_rel:REL_*`
  - `joy_btn:1..56` or `joy_btn:BTN_*`, `joy_axis:<axis>` (Windows DirectInput: `ABS_X/Y/Z/RX/RY/RZ/THROTTLE/RUDDER`, `ABS_HAT0X/Y`, `ABS_HAT1X/Y`)
  - `gamepad_btn:A` (or `BTN_*`), `gamepad_axis:<axis>` (Windows XInput: `ABS_X/Y/Z/RX/RY/RZ`, `ABS_HAT0X/Y`)
- **Translators**:
  - Bare target string in `to:` implies `btn_to_btn`.
  - Tagged objects: `btn_to_btn`, `btn_to_axis`, `btn_to_rel`, `axis_to_axis`, `axis_to_btn`, `axis_to_rel`, `pedal_to_btn`, `pedal_to_numpad`, `toggle`, `pulse`, `multi`, `chord`, `combined_axis`, `thumbstick`, `shift` / `layer`.
  - `to:` also accepts a list of translators on the same input.
- **Validation**: Always run `cpit check` after editing configs to verify YAML syntax, device aliases, and profile compilation.
