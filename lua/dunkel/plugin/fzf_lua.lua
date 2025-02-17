local hi = require('dunkel.colorscheme.util').hi
local ripgrep = require('dunkel.util.ripgrep')

local M = {
  ripgrep_arguments = nil
}

local ripgrep_arguments = function(theme)
  return table.concat(
    {
      table.concat(ripgrep.clear_all(), ' '),
      table.concat(ripgrep.line(theme.rgb), ' '),
      table.concat(ripgrep.match(theme.rgb), ' '),
      table.concat(ripgrep.path(theme.rgb), ' '),
    },
    ' '
  )
end

local configure_ripgrep = function(theme)
  if _G.FzfLua == nil then
    return
  end

  local arguments = ripgrep_arguments(theme)

  if M.ripgrep_arguments == nil then
    M.ripgrep_arguments =
        _G.FzfLua.config.setup_opts.grep.rg_opts or
        _G.FzfLua.defaults.grep.rg_opts
  end

  _G.FzfLua.config.setup_opts.grep.rg_opts = string.format(
    "%s %s",
    arguments,
    M.ripgrep_arguments
  )
end

local configure = function(dunkel)
  local theme = dunkel.settings.theme.hex

  -- Set the highlight groups with constant values
  hi('FzfLuaBackdrop', { bg = theme.background })
  hi('FzfLuaBufFlagAlt', { fg = theme.foreground })
  hi('FzfLuaBufFlagCur', { fg = theme.foreground })
  hi('FzfLuaBufNr', { fg = theme.foreground })
  hi('FzfLuaHeaderBind', { fg = theme.foreground, bg = theme.background })
  hi('FzfLuaHeaderText', { fg = theme.foreground, bg = theme.background })
  hi('FzfLuaLivePrompt', { fg = theme.foreground })
  hi('FzfLuaLiveSym', { fg = theme.foreground })
  hi('FzfLuaPathColNr', { fg = theme.gray })
  hi('FzfLuaPathLineNr', { fg = theme.gray })
  hi('FzfLuaTabMarker', { fg = theme.foreground, bg = theme.background })
  hi('FzfLuaTabTitle', { fg = theme.foreground })

  configure_ripgrep(dunkel.settings.theme)
end

return {
  configure = configure
}
