local alacritty = require('dunkel.command.colorscheme.application.alacritty')
local fzf = require('dunkel.command.colorscheme.application.fzf')
local ghostty = require('dunkel.command.colorscheme.application.ghostty')
local palette = require('dunkel.palette')
local pgcli = require('dunkel.command.colorscheme.application.pgcli')
local ripgrep = require('dunkel.command.colorscheme.application.ripgrep')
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
    ['alacritty'] = alacritty.generate,
    ['fzf'] = fzf.generate,
    ['ghostty'] = ghostty.generate,
    ['pgcli'] = pgcli.generate,
    ['ripgrep'] = ripgrep.generate,
  }
}

local applications = function(theme, command, ...)
  M.applications[command](theme)
end

local run = function(command, ...)
  local palette = M.palettes[command]
  local theme = M.themes[command](palette)

  applications(theme, ...)
end

return { run = run }
