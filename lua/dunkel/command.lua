local palette = require('dunkel.command.palette')
local theme = require('dunkel.command.theme')

local M = {
  command_handlers = {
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
