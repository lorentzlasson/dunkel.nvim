if vim.g.dunkel_loaded then
  return
end

vim.g.dunkel_loaded = true

local command_options = {
  nargs = "*"
}

local function command_handler(args)
  ---@diagnostic disable-next-line: deprecated
  require('dunkel.command').run(unpack(args.fargs))
end

vim.api.nvim_create_user_command('Dunkel', command_handler, command_options)
