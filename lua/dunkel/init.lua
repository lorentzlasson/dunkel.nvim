local palette = require('dunkel.palette')

local dunkel = {
  name = 'dunkel'
}

dunkel.default_options = {
  palette = palette,
}

dunkel.options = vim.deepcopy(dunkel.default_options)

return {
  load = function()
    vim.cmd [[ hi clear            ]]
    vim.cmd [[ set background=dark ]]

    vim.g.colors_name = dunkel.name

    dunkel.theme = {
      background        = dunkel.options.palette.background,
      background_bright = dunkel.options.palette.background_bright,
      blue              = dunkel.options.palette.blue,
      foreground        = dunkel.options.palette.foreground,
      gray              = dunkel.options.palette.gray,
      green             = dunkel.options.palette.green,
      magenta           = dunkel.options.palette.magenta,
      red               = dunkel.options.palette.red,
      teal              = dunkel.options.palette.teal,
      white             = dunkel.options.palette.white,
      white_bright      = dunkel.options.palette.white_bright,
      yellow            = dunkel.options.palette.yellow,
    }

    dunkel.theme.search_background = dunkel.theme.background_bright
    dunkel.theme.search_foreground = dunkel.theme.white_bright

    vim.api.nvim_set_hl(0, 'Added', { fg = dunkel.theme.green })
    vim.api.nvim_set_hl(0, 'Changed', { fg = dunkel.theme.teal })
    vim.api.nvim_set_hl(0, 'Comment', { fg = dunkel.theme.gray })
    vim.api.nvim_set_hl(0, 'Constant', { fg = dunkel.theme.white })
    vim.api.nvim_set_hl(0, 'CurSearch', { bg = dunkel.theme.search_background })
    vim.api.nvim_set_hl(0, 'Delimiter', { fg = dunkel.theme.red })

    vim.api.nvim_set_hl(0, 'DiagnosticError', { fg = dunkel.theme.red })
    vim.api.nvim_set_hl(0, 'DiagnosticHint', { fg = dunkel.theme.gray })
    vim.api.nvim_set_hl(0, 'DiagnosticInfo', { fg = dunkel.theme.white })
    vim.api.nvim_set_hl(0, 'DiagnosticOk', { fg = dunkel.theme.green })
    vim.api.nvim_set_hl(0, 'DiagnosticWarn', { fg = dunkel.theme.foreground, })

    vim.api.nvim_set_hl(0, 'DiagnosticSignError', { fg = dunkel.theme.red })
    vim.api.nvim_set_hl(0, 'DiagnosticSignHint', { fg = dunkel.theme.gray })
    vim.api.nvim_set_hl(0, 'DiagnosticSignInfo', { fg = dunkel.theme.white })
    vim.api.nvim_set_hl(0, 'DiagnosticSignOk', { fg = dunkel.theme.green })
    vim.api.nvim_set_hl(0, 'DiagnosticSignWarn', { fg = dunkel.theme.foreground })

    vim.api.nvim_set_hl(0, 'DiagnosticUnderlineError', { sp = dunkel.theme.background, underline = false })
    vim.api.nvim_set_hl(0, 'DiagnosticUnderlineHint', { sp = dunkel.theme.background, underline = false })
    vim.api.nvim_set_hl(0, 'DiagnosticUnderlineInfo', { sp = dunkel.theme.background, underline = false })
    vim.api.nvim_set_hl(0, 'DiagnosticUnderlineOk', { sp = dunkel.theme.background, underline = false })
    vim.api.nvim_set_hl(0, 'DiagnosticUnderlineWarn', { sp = dunkel.theme.background, underline = false })

    vim.api.nvim_set_hl(0, 'DiffAdd', { bg = '#3f4639' })
    vim.api.nvim_set_hl(0, 'DiffChange', { bg = '#394644' })
    vim.api.nvim_set_hl(0, 'DiffDelete', { bg = '#463939' })
    vim.api.nvim_set_hl(0, 'DiffText', { bg = '#394644', bold = true })

    vim.api.nvim_set_hl(0, 'Directory', { fg = dunkel.theme.foreground })
    vim.api.nvim_set_hl(0, 'Error', { fg = dunkel.theme.red, bg = 'bg' })
    vim.api.nvim_set_hl(0, 'Function', { fg = dunkel.theme.green })
    vim.api.nvim_set_hl(0, 'Identifier', { fg = dunkel.theme.foreground })
    vim.api.nvim_set_hl(0, 'ModeMsg', { fg = dunkel.theme.white })
    vim.api.nvim_set_hl(0, 'MoreMsg', { fg = dunkel.theme.white })
    vim.api.nvim_set_hl(0, 'Normal', { fg = dunkel.theme.foreground, bg = dunkel.theme.background })
    vim.api.nvim_set_hl(0, 'NormalFloat', { fg = dunkel.theme.foreground })
    vim.api.nvim_set_hl(0, 'Operator', { fg = dunkel.theme.white })
    vim.api.nvim_set_hl(0, 'PreProc', { fg = dunkel.theme.red })
    vim.api.nvim_set_hl(0, 'Question', { fg = dunkel.theme.foreground })
    vim.api.nvim_set_hl(0, 'QuickFixLine', { fg = dunkel.theme.red })
    vim.api.nvim_set_hl(0, 'Search', { fg = dunkel.theme.search_foreground, bg = dunkel.theme.search_background })
    vim.api.nvim_set_hl(0, 'Special', { fg = dunkel.theme.red })
    vim.api.nvim_set_hl(0, 'Statement', { fg = dunkel.theme.red })
    vim.api.nvim_set_hl(0, 'StatusLine', { fg = dunkel.theme.foreground })
    vim.api.nvim_set_hl(0, 'String', { fg = dunkel.theme.white })
    vim.api.nvim_set_hl(0, 'Title', { fg = dunkel.theme.foreground })
    vim.api.nvim_set_hl(0, 'Todo', { fg = dunkel.theme.foreground })
    vim.api.nvim_set_hl(0, 'Type', { fg = dunkel.theme.green })
    vim.api.nvim_set_hl(0, 'WarningMsg', { fg = dunkel.theme.foreground })
    vim.api.nvim_set_hl(0, 'FloatBorder', { fg = dunkel.theme.gray })

    vim.api.nvim_set_hl(0, '@_label', { fg = dunkel.theme.blue })
    vim.api.nvim_set_hl(0, '@_url', { fg = dunkel.theme.magenta })
    vim.api.nvim_set_hl(0, '@function.call.bash', { fg = dunkel.theme.green })
    vim.api.nvim_set_hl(0, '@function.call.sql', { fg = dunkel.theme.green })
    vim.api.nvim_set_hl(0, '@function.make', { fg = dunkel.theme.red })
    vim.api.nvim_set_hl(0, '@lsp.mod.defaultLibrary.lua', { fg = dunkel.theme.red })
    vim.api.nvim_set_hl(0, '@lsp.type.macro.rust', { fg = dunkel.theme.green })
    vim.api.nvim_set_hl(0, '@lsp.type.enumMember.rust', { fg = dunkel.theme.foreground })

    vim.api.nvim_set_hl(0, '@markup.heading.1.markdown', { fg = dunkel.theme.red })
    vim.api.nvim_set_hl(0, '@markup.heading.2.markdown', { fg = dunkel.theme.green })
    vim.api.nvim_set_hl(0, '@markup.link.label.markdown_inline', { fg = dunkel.theme.blue })
    vim.api.nvim_set_hl(0, '@markup.link.markdown_inline', { fg = dunkel.theme.magenta })

    vim.api.nvim_set_hl(0, '@module.go', { fg = dunkel.theme.foreground })
    vim.api.nvim_set_hl(0, '@lsp.typemod.variable.global.lua', { fg = dunkel.theme.red })
    vim.api.nvim_set_hl(0, '@type.css', { fg = dunkel.theme.red })
    vim.api.nvim_set_hl(0, '@variable', { fg = dunkel.theme.foreground })

    vim.api.nvim_set_hl(0, 'GitGutterAdd', { fg = dunkel.theme.green })
    vim.api.nvim_set_hl(0, 'GitGutterChange', { fg = dunkel.theme.magenta })
    vim.api.nvim_set_hl(0, 'GitGutterDelete', { fg = dunkel.theme.red })

    vim.api.nvim_set_hl(0, 'NvimTreeFolderIcon', { fg = dunkel.theme.blue })
    vim.api.nvim_set_hl(0, 'NvimTreeGitDirtyIcon', { fg = dunkel.theme.magenta })
  end,

  setup = function(options)
    dunkel.options = vim.tbl_deep_extend(
      'force',
      dunkel.default_options,
      options
    )
  end
}
