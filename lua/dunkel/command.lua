local colorscheme = require('dunkel.command.colorscheme')
local palette = require('dunkel.command.palette')
local theme = require('dunkel.command.theme')

local M = {
  command_handlers = {
    colorscheme = colorscheme.run,
    palette = palette.run,
    theme = theme.run
  }
}

local run = function(command, ...)
  if M.command_handlers[command] then
    M.command_handlers[command](...)
  end
end

return {
  run = run,
}
