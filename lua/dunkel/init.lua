local colorscheme = require('dunkel.colorscheme')
local palette = require('dunkel.palette')
local theme = require('dunkel.theme')

local dunkel = {
  settings = {
    kontrast = false,
    dark_mode = false,
    palette = nil,
    theme = nil,
  },
  plugins = {
    fzf_lua = 'dunkel.plugin.fzf_lua',
    nvim_tree = 'dunkel.plugin.nvim_tree',
    vim_gitgutter = 'dunkel.plugin.vim_gitgutter',
  },
  opts = {},
}

local apply = function(opts)
  if opts.kontrast then
    vim.g.colors_name = 'dunkel-kontrast'
  else
    vim.g.colors_name = 'dunkel'
  end

  dunkel.settings.kontrast = opts.kontrast
  dunkel.settings.dark_mode = vim.o.background == 'dark'

  dunkel.settings.palette = palette.resolve(dunkel.settings)

  if dunkel.settings.dark_mode then
    dunkel.settings.theme = theme.dark(dunkel.settings.palette)
  else
    dunkel.settings.theme = theme.light(dunkel.settings.palette)
  end

  colorscheme.configure(dunkel)
end

local reload = function()
  apply({ kontrast = dunkel.settings.kontrast })
end

local run = function(opts)
  local au_group = vim.api.nvim_create_augroup('dunkel', { clear = true })

  vim.api.nvim_create_autocmd(
    { "OptionSet" },
    {
      callback = reload,
      group = au_group,
      pattern = { "background" },
    }
  )

  apply(opts)
end

local setup = function(opts)
  dunkel.opts = vim.tbl_deep_extend('force', {}, opts)
end

return {
  run = run,
  setup = setup,
}
