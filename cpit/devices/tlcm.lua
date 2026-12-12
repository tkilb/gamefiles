-- Real hardware device map for Thrustmaster T-LCM Sim Pedals
-- Hardware: Vendor=044f Product=b371 ("Thrustmaster Sim Pedals")

return {
  id = "tlcm",
  match = {
    vendor = 0x044f,
    product = 0xb371,
    name = "Thrustmaster Sim Pedals",
  },
  grab = true,
  aliases = {
    left  = "ABS_X",
    right = "ABS_Y",
    brake = "ABS_Z",
  },
}
