local palette_kontrast = require('dunkel.palette.kontrast')
local palette_normal = require('dunkel.palette.normal')

local M = {
  palettes = {
    ['dark']           = palette_normal.dark,
    ['dark-kontrast']  = palette_kontrast.light,
    ['light']          = palette_normal.light,
    ['light-kontrast'] = palette_kontrast.light,
  }
}

local run = function(command)
  local palette = M.palettes[command]
  if palette == nil then
    return
  end

  local output = {}

  for key, value in pairs(palette) do
    output[key] = value:rgb():hex()
  end

  print(vim.fn.json_encode(output))
end

return { run = run }
