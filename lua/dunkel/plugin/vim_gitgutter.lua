local hi = require('dunkel.colorscheme.util').hi

local configure = function(dunkel)
  local theme = dunkel.settings.theme.hex

  hi('GitGutterAdd', { fg = theme.green })
  hi('GitGutterChange', { fg = theme.orange })
  hi('GitGutterDelete', { fg = theme.red })
end

return {
  configure = configure
}
