local wezterm = require('wezterm')
local mux = wezterm.mux

local M = {}

M.setup = function()
   wezterm.on('gui-startup', function(cmd)
      local _, _, window = mux.spawn_window(cmd or {})
      window:gui_window():maximize()
      -- Solid background on startup (deliberate): the backdrop keys remain
      -- available on demand, but launch never paints a wallpaper by itself.
   end)
end

return M
