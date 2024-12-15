local colorscheme = require('dunkel.colorscheme')
local palette = require('dunkel.palette')
local theme = require('dunkel.theme')

local DEFAULT_OPTS = { kontrast = false }

local dunkel = {
  settings = {
    kontrast = false,
    dark_mode = false,
    palette = nil,
    theme = nil,
  },
  opts = {},
  load_opts = {},
  setup_opts = {},
}

local function get_color_name(settings)
  if settings.kontrast then
    return 'dunkel-kontrast'
  else
    return 'dunkel'
  end
end

local function apply()
  dunkel.opts = vim.tbl_deep_extend('force', dunkel.setup_opts, dunkel.load_opts)

  dunkel.settings.kontrast = dunkel.opts.kontrast
  dunkel.settings.dark_mode = vim.o.background == 'dark'

  vim.g.colors_name = get_color_name(dunkel.settings)

  dunkel.settings.palette = palette.resolve(dunkel.settings)

  if dunkel.opts.before ~= nil then
    dunkel.opts.before(dunkel.settings)
  end

  dunkel.settings.theme = theme.new(dunkel.settings)

  colorscheme.configure(dunkel.settings)

  if dunkel.opts.on_post ~= nil then
    dunkel.opts.on_post(dunkel.settings)
  end
end

local function load(opts)
  dunkel.load_opts = vim.tbl_deep_extend('force', DEFAULT_OPTS, opts or {})
  apply()
end

local function setup(opts)
  dunkel.setup_opts = vim.tbl_deep_extend(
    'force',
    DEFAULT_OPTS,
    opts
  )
end

local au_group = vim.api.nvim_create_augroup('dunkel', { clear = true })

vim.api.nvim_create_autocmd({ "OptionSet" }, {
  group = au_group,
  pattern = { "background" },
  callback = apply,
})

return {
  load = load,
  setup = setup,
}
