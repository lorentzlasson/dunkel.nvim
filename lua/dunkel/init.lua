local palette = require('dunkel.palette')
local reload = require('dunkel.util').reload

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
    --reload()

    opts = opts or { kontrast = false }

    vim.cmd.highlight('clear')

    if opts.kontrast then
      dunkel.name = 'dunkel-kontrast'
      if vim.o.background == 'dark' then
        dunkel.options.palette = palette.kontrast.dark
      else
        dunkel.options.palette = palette.kontrast.light
      end
    else
      dunkel.name = 'dunkel'
      if vim.o.background == 'dark' then
        dunkel.options.palette = palette.normal.dark
      else
        dunkel.options.palette = palette.normal.light
      end
    end

    vim.g.colors_name = dunkel.name

    if vim.o.background == 'dark' then
      local theme = {
        background       = dunkel.options.palette.background:rgb():hex(),
        background_dark  = dunkel.options.palette.background_dark:rgb():hex(),
        background_light = dunkel.options.palette.background_light:rgb():hex(),
        contrast         = dunkel.options.palette.contrast:rgb():hex(),
        contrast_light   = dunkel.options.palette.contrast_light:rgb():hex(),
        foreground       = dunkel.options.palette.foreground:rgb():hex(),
        gray             = dunkel.options.palette.gray:rgb():hex(),
        green            = dunkel.options.palette.green:rgb():hex(),
        orange           = dunkel.options.palette.orange:rgb():hex(),
        red              = dunkel.options.palette.red:rgb():hex(),
      }
      dunkel.theme = vim.tbl_deep_extend('force', theme, dunkel.options.theme)
    else
      local theme = {
        background       = dunkel.options.palette.background:rgb():hex(),
        background_dark  = dunkel.options.palette.background_light:rgb():hex(),
        background_light = dunkel.options.palette.background_dark:rgb():hex(),
        contrast         = dunkel.options.palette.contrast:rgb():hex(),
        contrast_light   = dunkel.options.palette.contrast_light:rgb():hex(),
        foreground       = dunkel.options.palette.foreground:rgb():hex(),
        gray             = dunkel.options.palette.gray:rgb():hex(),
        green            = dunkel.options.palette.green:rgb():hex(),
        orange           = dunkel.options.palette.orange:rgb():hex(),
        red              = dunkel.options.palette.red:rgb():hex(),
      }
      dunkel.theme = vim.tbl_deep_extend('force', theme, dunkel.options.theme)
    end

    hi('Added', { fg = dunkel.theme.green })
    hi('Changed', { fg = dunkel.theme.orange })
    hi('ColorColumn', { bg = dunkel.theme.background_dark })
    hi('Comment', { fg = dunkel.theme.gray })
    hi('Conceal', { fg = dunkel.theme.contrast, bg = dunkel.theme.background_dark })
    hi('Constant', { fg = dunkel.theme.contrast })
    hi('CurSearch', { fg = dunkel.theme.contrast, bg = dunkel.theme.background_light, bold = true, underline = true })
    hi('Cursor', { reverse = true })
    hi('CursorColumn', { bg = dunkel.theme.background_light })
    hi('CursorLine', { bg = dunkel.theme.background_light })
    hi('CursorLineNr', { fg = dunkel.theme.foreground })
    hi('Delimiter', { fg = dunkel.theme.red })

    hi('DiagnosticError', { fg = dunkel.theme.red })
    hi('DiagnosticHint', { fg = dunkel.theme.gray })
    hi('DiagnosticInfo', { fg = dunkel.theme.contrast })
    hi('DiagnosticOk', { fg = dunkel.theme.green })
    hi('DiagnosticWarn', { fg = dunkel.theme.orange, })

    hi('DiagnosticSignError', { fg = dunkel.theme.red })
    hi('DiagnosticSignHint', { fg = dunkel.theme.gray })
    hi('DiagnosticSignInfo', { fg = dunkel.theme.contrast })
    hi('DiagnosticSignOk', { fg = dunkel.theme.green })
    hi('DiagnosticSignWarn', { fg = dunkel.theme.orange })

    hi('DiagnosticUnderlineError', { sp = dunkel.theme.red, underline = true })
    hi('DiagnosticUnderlineHint', { sp = dunkel.theme.gray, underline = true })
    hi('DiagnosticUnderlineInfo', { sp = dunkel.theme.contrast, underline = true })
    hi('DiagnosticUnderlineOk', { sp = dunkel.theme.green, underline = true })
    hi('DiagnosticUnderlineWarn', { sp = dunkel.theme.orange, underline = true })

    -- TODO: Investigate how other platforms, git(hub|lab), codeberg, etc, prefer to show this
    hi('DiffAdd', { fg = dunkel.theme.green, bg = dunkel.theme.background_light })
    hi('DiffChange', { fg = dunkel.theme.orange, bg = dunkel.theme.background_light })
    hi('DiffDelete', { fg = dunkel.theme.red, bg = dunkel.theme.background_light })
    hi('DiffText', { fg = dunkel.theme.orange, bold = true })

    hi('Directory', { fg = dunkel.theme.foreground })
    hi('Error', { fg = dunkel.theme.red })
    hi('ErrorMsg', { fg = dunkel.theme.red })
    hi('FloatBorder', { fg = dunkel.theme.gray })
    hi('Folded', { fg = dunkel.theme.gray })
    hi('Function', { fg = dunkel.theme.green })
    hi('Identifier', { fg = dunkel.theme.foreground })
    hi('LineNr', { fg = dunkel.theme.gray })
    hi('MatchParen', { fg = dunkel.theme.contrast, bold = true })
    hi('ModeMsg', { fg = dunkel.theme.contrast })
    hi('MoreMsg', { fg = dunkel.theme.contrast })
    hi('NonText', { fg = dunkel.theme.gray })
    hi('Normal', { fg = dunkel.theme.foreground, bg = dunkel.theme.background })
    hi('NormalFloat', { bg = dunkel.theme.background_light })
    hi('Operator', { fg = dunkel.theme.contrast })
    hi('Pmenu', { bg = dunkel.theme.background_light })
    hi('PmenuSel', { bg = dunkel.theme.background, bold = true })
    hi('PmenuThumb', { bg = dunkel.theme.gray })
    hi('PreProc', { fg = dunkel.theme.red })
    hi('Question', { fg = dunkel.theme.foreground })
    hi('QuickFixLine', { fg = dunkel.theme.red })
    hi('Removed', { fg = dunkel.theme.red })
    hi('Search', { bg = dunkel.theme.gray, fg = dunkel.theme.background_dark, bold = true })
    hi('SignColumn', { fg = dunkel.theme.gray })
    hi('Special', { fg = dunkel.theme.red })
    hi('SpellBad', { sp = dunkel.theme.red, undercurl = true })
    hi('SpellCap', { sp = dunkel.theme.orange, undercurl = true })
    hi('SpellLocal', { sp = dunkel.theme.foreground, undercurl = true })
    hi('SpellRare', { sp = dunkel.theme.contrast, undercurl = true })
    hi('Statement', { fg = dunkel.theme.red })
    hi('StatusLine', { fg = dunkel.theme.foreground, bg = dunkel.theme.background_light, bold = true })
    hi('StatusLineNC', { fg = dunkel.theme.foreground, bg = dunkel.theme.background_light })
    hi('StatusLineTermNC', { fg = dunkel.theme.foreground, bg = dunkel.theme.background_light })
    hi('String', { fg = dunkel.theme.contrast })
    hi('TabLineSel', { fg = dunkel.theme.foreground, bg = dunkel.theme.background, bold = true })
    hi('Title', { fg = dunkel.theme.foreground })
    hi('Todo', { fg = dunkel.theme.foreground })
    hi('Type', { fg = dunkel.theme.green })
    hi('Visual', { bg = dunkel.theme.gray, fg = dunkel.theme.background })
    hi('WarningMsg', { fg = dunkel.theme.foreground })
    hi('WinBar', { fg = dunkel.theme.foreground, bg = dunkel.theme.background_light, bold = true })
    hi('WinBarNC', { fg = dunkel.theme.foreground, bg = dunkel.theme.background_light })

    hi('lCursor', { reverse = true })

    hi('@_label', { fg = dunkel.theme.orange })
    hi('@_url', { fg = dunkel.theme.orange })
    hi('@function.call.bash', { fg = dunkel.theme.green })
    hi('@function.call.sql', { fg = dunkel.theme.green })
    hi('@function.make', { fg = dunkel.theme.red })
    hi('@lsp.mod.defaultLibrary.lua', { fg = dunkel.theme.red })
    hi('@lsp.type.macro.rust', { fg = dunkel.theme.green })
    hi('@lsp.type.enumMember.rust', { fg = dunkel.theme.foreground })

    hi('@module.go', { fg = dunkel.theme.foreground })
    hi('@type.css', { fg = dunkel.theme.red })
    hi('@variable', { fg = dunkel.theme.foreground })

    hi('GitGutterAdd', { fg = dunkel.theme.green })
    hi('GitGutterChange', { fg = dunkel.theme.orange })
    hi('GitGutterDelete', { fg = dunkel.theme.red })

    hi('NvimTreeFolderIcon', { fg = dunkel.theme.orange })
    hi('NvimTreeGitDirtyIcon', { fg = dunkel.theme.orange })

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
