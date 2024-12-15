local colorscheme = require('dunkel.colorscheme')
local palette = require('dunkel.palette')
local theme = require('dunkel.theme')

local default_opts = { kontrast = false }

local dunkel = {
  settings = {
    kontrast = false,
    dark_mode = false,
    palette = nil,
    theme = nil,
  },
  opts = {}
}

local function get_color_name(settings)
  if settings.kontrast then
    return 'dunkel-kontrast'
  else
    return 'dunkel'
  end
end

local function load(opts)
  dunkel.opts = vim.tbl_deep_extend('force', dunkel.opts, opts or {})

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

local function setup(opts)
  dunkel.opts = vim.tbl_deep_extend(
    'force',
    default_opts,
    opts
  )
end

return {
  load = load,
  setup = setup,
}
