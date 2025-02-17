local fzf = require('dunkel.command.colorscheme.application.fzf')
local palette = require('dunkel.palette')
local theme = require('dunkel.theme')

local M = {
  palettes     = {
    ['dark']           = palette.normal.dark,
    ['dark-kontrast']  = palette.kontrast.dark,
    ['light']          = palette.normal.light,
    ['light-kontrast'] = palette.kontrast.light,
  },
  themes       = {
    ['dark']           = theme.dark,
    ['dark-kontrast']  = theme.dark,
    ['light']          = theme.light,
    ['light-kontrast'] = theme.light,
  },
  applications = {
    ['fzf'] = fzf.generate,
  }
}

local applications = function(theme, command, ...)
  local result = M.applications[command](theme)
  print(result)
end

local run = function(command, ...)
  local palette = M.palettes[command]
  local theme = M.themes[command](palette)

  applications(theme, ...)
end

return { run = run }
