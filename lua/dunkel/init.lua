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
  opts = {},
}

local function apply(opts)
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

local function run(opts)
  apply(opts)
end

local reload = function()
  apply({ kontrast = dunkel.settings.kontrast })
end

local function setup(opts)
  dunkel.opts = vim.tbl_deep_extend('force', {}, opts)
end

local au_group = vim.api.nvim_create_augroup('dunkel', { clear = true })

vim.api.nvim_create_autocmd(
  { "OptionSet" },
  {
    callback = reload,
    group = au_group,
    pattern = { "background" },
  }
)

return {
  run = run,
  setup = setup,
}
