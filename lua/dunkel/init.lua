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

local function get_color_name(settings)
  if settings.kontrast then
    return 'dunkel-kontrast'
  else
    return 'dunkel'
  end
end

local function apply(opts)
  dunkel.settings.kontrast = opts.kontrast
  dunkel.settings.dark_mode = vim.o.background == 'dark'

  vim.g.colors_name = get_color_name(dunkel.settings)

  dunkel.settings.palette = palette.resolve(dunkel.settings)

  dunkel.settings.theme = theme.new(dunkel.settings)

  colorscheme.configure(dunkel.settings)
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
