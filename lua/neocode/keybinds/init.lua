local profile_name = require("neocode").config.keymap or "vim"
local profile = require("neocode.keybinds." .. profile_name)

return profile