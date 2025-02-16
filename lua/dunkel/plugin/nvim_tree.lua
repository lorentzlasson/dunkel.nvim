local hi = require('dunkel.colorscheme.util').hi

local configure = function(dunkel)
  local theme = dunkel.settings.theme.hex

  hi('NvimTreeFolderIcon', { fg = theme.orange })
  hi('NvimTreeGitDirtyIcon', { fg = theme.orange })
end

return {
  configure = configure
}
