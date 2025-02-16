local palette_kontrast = require('dunkel.palette.kontrast')
local palette_normal = require('dunkel.palette.normal')
local theme = require('dunkel.theme')

local M = {
  palettes = {
    ['dark']           = palette_normal.dark,
    ['dark-kontrast']  = palette_kontrast.dark,
    ['light']          = palette_normal.light,
    ['light-kontrast'] = palette_kontrast.light,
  },
  theme_handler = {
    ['dark']           = theme.dark,
    ['dark-kontrast']  = theme.dark,
    ['light']          = theme.light,
    ['light-kontrast'] = theme.light,
  }
}

local run = function(command)
  local palette = M.palettes[command]
  if palette == nil then
    return
  end

  local theme = M.theme_handler[command](palette)

  print(vim.fn.json_encode(theme.hex))
end

return { run = run }
