local palette = require('dunkel.palette')

local hi = function(group, value)
  -- TODO: Read more about this
  value.force = true

  -- TODO: Read more about this
  value.cterm = value.cterm or {}

  vim.api.nvim_set_hl(0, group, value)
end

local dunkel = {}

dunkel.default_options = {
  palette = palette,
  theme = {},
  on_post = nil,
}

dunkel.options = vim.deepcopy(dunkel.default_options)

return {
  load = function(opts)
    opts = opts or { kontrast = false }

    vim.cmd.highlight('clear')

    -- TODO:
    --  Think about introducing a 'light' theme and not setting this
    --  and leaving it up to the user
    vim.o.background = 'dark'

    if opts.kontrast then
      dunkel.name = 'dunkel-kontrast'
      dunkel.options.palette = palette.kontrast
    else
      dunkel.name = 'dunkel'
      dunkel.options.palette = palette.normal
    end

    vim.g.colors_name = dunkel.name

    local theme = {
      background       = dunkel.options.palette.background:rgb():hex(),
      background_light = dunkel.options.palette.background_light:rgb():hex(),
      blue             = dunkel.options.palette.blue:rgb():hex(),
      foreground       = dunkel.options.palette.foreground:rgb():hex(),
      gray             = dunkel.options.palette.gray:rgb():hex(),
      green            = dunkel.options.palette.green:rgb():hex(),
      magenta          = dunkel.options.palette.magenta:rgb():hex(),
      red              = dunkel.options.palette.red:rgb():hex(),
      teal             = dunkel.options.palette.teal:rgb():hex(),
      white            = dunkel.options.palette.white:rgb():hex(),
      white_light      = dunkel.options.palette.white_light:rgb():hex(),
      yellow           = dunkel.options.palette.yellow:rgb():hex(),
    }
    theme.search_background = theme.background_light
    theme.search_foreground = theme.white_light

    dunkel.theme = vim.tbl_deep_extend('force', theme, dunkel.options.theme)

    hi('Added', { fg = dunkel.theme.green })
    hi('Changed', { fg = dunkel.theme.blue })
    hi('Comment', { fg = dunkel.theme.gray })
    hi('Conceal', { fg = dunkel.theme.white_light, bg = dunkel.theme.background_light })
    hi('Constant', { fg = dunkel.theme.white })
    hi('CurSearch', { bg = dunkel.theme.search_background })
    hi('Delimiter', { fg = dunkel.theme.red })

    hi('DiagnosticError', { fg = dunkel.theme.red })
    hi('DiagnosticHint', { fg = dunkel.theme.gray })
    hi('DiagnosticInfo', { fg = dunkel.theme.white })
    hi('DiagnosticOk', { fg = dunkel.theme.green })
    hi('DiagnosticWarn', { fg = dunkel.theme.foreground, })

    hi('DiagnosticSignError', { fg = dunkel.theme.red })
    hi('DiagnosticSignHint', { fg = dunkel.theme.gray })
    hi('DiagnosticSignInfo', { fg = dunkel.theme.white })
    hi('DiagnosticSignOk', { fg = dunkel.theme.green })
    hi('DiagnosticSignWarn', { fg = dunkel.theme.foreground })

    -- TODO: Investigate how other platforms, git(hub|lab), codeberg, etc, prefer to show this
    hi('DiffAdd', { bg = '#3f4639' })
    hi('DiffChange', { bg = '#394644' })
    hi('DiffDelete', { bg = '#463939' })
    hi('DiffText', { bg = '#394644', bold = true })

    hi('Directory', { fg = dunkel.theme.foreground })
    hi('Error', { fg = dunkel.theme.red })
    hi('ErrorMsg', { fg = dunkel.theme.red })
    hi('Function', { fg = dunkel.theme.green })
    hi('Identifier', { fg = dunkel.theme.foreground })
    hi('ModeMsg', { fg = dunkel.theme.white })
    hi('MoreMsg', { fg = dunkel.theme.white })
    hi('Normal', { fg = dunkel.theme.foreground, bg = dunkel.theme.background })
    hi('NormalFloat', { fg = dunkel.theme.foreground })
    hi('Operator', { fg = dunkel.theme.white })
    hi('PreProc', { fg = dunkel.theme.red })
    hi('Question', { fg = dunkel.theme.foreground })
    hi('QuickFixLine', { fg = dunkel.theme.red })
    hi('Removed', { fg = dunkel.theme.red })
    hi('Search', { fg = dunkel.theme.search_foreground, bg = dunkel.theme.search_background })
    hi('Special', { fg = dunkel.theme.red })
    hi('Statement', { fg = dunkel.theme.red })
    hi('StatusLine', { fg = dunkel.theme.foreground })
    hi('String', { fg = dunkel.theme.white })
    hi('Title', { fg = dunkel.theme.foreground })
    hi('Todo', { fg = dunkel.theme.foreground })
    hi('Type', { fg = dunkel.theme.green })
    hi('WarningMsg', { fg = dunkel.theme.foreground })
    hi('FloatBorder', { fg = dunkel.theme.gray })

    hi('@_label', { fg = dunkel.theme.blue })
    hi('@_url', { fg = dunkel.theme.magenta })
    hi('@function.call.bash', { fg = dunkel.theme.green })
    hi('@function.call.sql', { fg = dunkel.theme.green })
    hi('@function.make', { fg = dunkel.theme.red })
    hi('@lsp.mod.defaultLibrary.lua', { fg = dunkel.theme.red })
    hi('@lsp.type.macro.rust', { fg = dunkel.theme.green })
    hi('@lsp.type.enumMember.rust', { fg = dunkel.theme.foreground })

    hi('@markup.heading.1.markdown', { fg = dunkel.theme.red })
    hi('@markup.heading.2.markdown', { fg = dunkel.theme.green })
    hi('@markup.link.label.markdown_inline', { fg = dunkel.theme.blue })
    hi('@markup.link.markdown_inline', { fg = dunkel.theme.magenta })

    hi('@module.go', { fg = dunkel.theme.foreground })
    hi('@type.css', { fg = dunkel.theme.red })
    hi('@variable', { fg = dunkel.theme.foreground })

    hi('GitGutterAdd', { fg = dunkel.theme.green })
    hi('GitGutterChange', { fg = dunkel.theme.magenta })
    hi('GitGutterDelete', { fg = dunkel.theme.red })

    hi('NvimTreeFolderIcon', { fg = dunkel.theme.blue })
    hi('NvimTreeGitDirtyIcon', { fg = dunkel.theme.magenta })

    if dunkel.options.on_post ~= nil then
      dunkel.options.on_post(dunkel.theme)
    end
  end,

  setup = function(options)
    dunkel.options = vim.tbl_deep_extend(
      'force',
      dunkel.default_options,
      options
    )
  end
}
