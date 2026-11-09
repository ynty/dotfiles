-- Pull in the wezterm API
local wezterm = require 'wezterm'

-- This will hold the configuration.
local config = wezterm.config_builder()

-- Change the initial geometry for new windows.
config.initial_cols = 185
config.initial_rows = 50

config.font_size = 13

-- wezterm.gui is not available to the mux server, so take care to
-- do something reasonable when this config is evaluated by the mux
function get_appearance()
  if wezterm.gui then
    return wezterm.gui.get_appearance()
  end
  return 'Dark'
end

function scheme_for_appearance(appearance)
  if appearance:find 'Dark' then
    return 'Modus-Vivendi'
  else
    return 'Modus-Operandi'
  end
end

config.color_scheme = scheme_for_appearance(get_appearance())

-- Change the background opacity
config.window_background_opacity = 0.8

-- Finally, return the configuration to wezterm:
return config

