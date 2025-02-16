local hi = require('dunkel.colorscheme.util').hi

local function configure(dunkel)
  local theme = dunkel.settings.theme.hex

  vim.cmd.highlight('clear')

  hi('Added', { fg = theme.green })
  hi('Changed', { fg = theme.orange })
  hi('ColorColumn', { bg = theme.background_dark })
  hi('Comment', { fg = theme.gray })
  hi('Conceal', { fg = theme.gray, bg = theme.background })
  hi('Constant', { fg = theme.contrast })
  hi('CurSearch', { fg = theme.contrast, bg = theme.background_light, bold = true, underline = true })
  hi('Cursor', { reverse = true })
  hi('CursorColumn', { bg = theme.background_light })
  hi('CursorLine', { bg = theme.background_light })
  hi('CursorLineNr', { fg = theme.foreground })
  hi('Delimiter', { fg = theme.red })

  hi('DiagnosticError', { fg = theme.red })
  hi('DiagnosticHint', { fg = theme.gray })
  hi('DiagnosticInfo', { fg = theme.contrast })
  hi('DiagnosticOk', { fg = theme.green })
  hi('DiagnosticWarn', { fg = theme.orange, })

  hi('DiagnosticSignError', { fg = theme.red })
  hi('DiagnosticSignHint', { fg = theme.gray })
  hi('DiagnosticSignInfo', { fg = theme.contrast })
  hi('DiagnosticSignOk', { fg = theme.green })
  hi('DiagnosticSignWarn', { fg = theme.orange })

  hi('DiagnosticUnderlineError', { sp = theme.gray, underline = true })
  hi('DiagnosticUnderlineHint', { sp = theme.gray, underline = true })
  hi('DiagnosticUnderlineInfo', { sp = theme.gray, underline = true })
  hi('DiagnosticUnderlineOk', { sp = theme.gray, underline = true })
  hi('DiagnosticUnderlineWarn', { sp = theme.gray, underline = true })

  hi('DiffAdd', { fg = theme.green, bg = theme.background_dark })
  hi('DiffChange', { bg = theme.background_dark })
  hi('DiffDelete', { fg = theme.red, bg = theme.background_dark })
  hi('DiffText', { fg = theme.orange, bg = theme.background_dark, bold = true })

  hi('Directory', { fg = theme.foreground })
  hi('Error', { fg = theme.red })
  hi('ErrorMsg', { fg = theme.red })
  hi('FloatBorder', { fg = theme.gray })
  hi('Folded', { fg = theme.gray })
  hi('Function', { fg = theme.green })
  hi('Identifier', { fg = theme.foreground })
  hi('LineNr', { fg = theme.gray })
  hi('MatchParen', { fg = theme.contrast, bold = true })
  hi('ModeMsg', { fg = theme.contrast })
  hi('MoreMsg', { fg = theme.contrast })
  hi('NonText', { fg = theme.gray })
  hi('Normal', { fg = theme.foreground, bg = theme.background })
  hi('NormalFloat', { bg = theme.background })
  hi('Operator', { fg = theme.contrast })
  hi('Pmenu', { bg = theme.background_light })
  hi('PmenuSel', { bg = theme.background, bold = true })
  hi('PmenuThumb', { bg = theme.gray })
  hi('PreProc', { fg = theme.red })
  hi('Question', { fg = theme.foreground })
  hi('QuickFixLine', { fg = theme.red })
  hi('Removed', { fg = theme.red })
  hi('Search', { bg = theme.gray, fg = theme.background_dark, bold = true })
  hi('SignColumn', { fg = theme.gray })
  hi('Special', { fg = theme.red })
  hi('SpellBad', { sp = theme.red, undercurl = true })
  hi('SpellCap', { sp = theme.orange, undercurl = true })
  hi('SpellLocal', { sp = theme.foreground, undercurl = true })
  hi('SpellRare', { sp = theme.contrast, undercurl = true })
  hi('Statement', { fg = theme.red })
  hi('StatusLine', { fg = theme.foreground, bg = theme.background_light, bold = true })
  hi('StatusLineNC', { fg = theme.foreground, bg = theme.background_light })
  hi('StatusLineTermNC', { fg = theme.foreground, bg = theme.background_light })
  hi('String', { fg = theme.contrast })
  hi('TabLineSel', { fg = theme.foreground, bg = theme.background, bold = true })
  hi('Title', { fg = theme.foreground })
  hi('Todo', { fg = theme.foreground })
  hi('Type', { fg = theme.green })
  hi('Visual', { bg = theme.gray, fg = theme.background })
  hi('WarningMsg', { fg = theme.foreground })
  hi('WinBar', { fg = theme.foreground, bg = theme.background_light, bold = true })
  hi('WinBarNC', { fg = theme.foreground, bg = theme.background_light })

  hi('lCursor', { reverse = true })

  hi('@_label', { fg = theme.orange })
  hi('@_url', { fg = theme.orange })
  hi('@function.call.bash', { fg = theme.green })
  hi('@function.call.sql', { fg = theme.green })
  hi('@function.make', { fg = theme.red })
  hi('@lsp.mod.defaultLibrary.lua', { fg = theme.red })
  hi('@lsp.type.macro.rust', { fg = theme.green })
  hi('@lsp.type.enumMember.rust', { fg = theme.foreground })

  hi('@module.go', { fg = theme.foreground })
  hi('@type.css', { fg = theme.red })
  hi('@variable', { fg = theme.foreground })

  hi('GitGutterAdd', { fg = theme.green })
  hi('GitGutterChange', { fg = theme.orange })
  hi('GitGutterDelete', { fg = theme.red })

  hi('NvimTreeFolderIcon', { fg = theme.orange })
  hi('NvimTreeGitDirtyIcon', { fg = theme.orange })

  hi('DunkelFzfBg', { bg = theme.background })
  hi('DunkelFzfBgPlus', { bg = theme.background })
  hi('DunkelFzfBorder', { fg = theme.foreground })
  hi('DunkelFzfFg', { fg = theme.foreground })
  hi('DunkelFzfFgPlus', { fg = theme.red })
  hi('DunkelFzfHeader', { fg = theme.foreground })
  hi('DunkelFzfHl', { fg = theme.red })
  hi('DunkelFzfHlPlus', { fg = theme.red })
  hi('DunkelFzfInfo', { fg = theme.foreground })
  hi('DunkelFzfMarker', { fg = theme.red })
  hi('DunkelFzfPointer', { fg = theme.red })
  hi('DunkelFzfPrompt', { fg = theme.foreground })
  hi('DunkelFzfSpinner', { fg = theme.red })

  vim.g.fzf_colors =
  {
    ['bg']      = { 'bg', 'DunkelFzfBg' },
    ['bg+']     = { 'bg', 'DunkelFzfBgPlus' },
    ['border']  = { 'fg', 'DunkelFzfBorder' },
    ['fg']      = { 'fg', 'DunkelFzfFg' },
    ['fg+']     = { 'fg', 'DunkelFzfFgPlus' },
    ['header']  = { 'fg', 'DunkelFzfHeader' },
    ['hl']      = { 'fg', 'DunkelFzfHl' },
    ['hl+']     = { 'fg', 'DunkelFzfHlPlus' },
    ['info']    = { 'fg', 'DunkelFzfInfo' },
    ['marker']  = { 'fg', 'DunkelFzfMarker' },
    ['pointer'] = { 'fg', 'DunkelFzfPointer' },
    ['prompt']  = { 'fg', 'DunkelFzfPrompt' },
    ['spinner'] = { 'fg', 'DunkelFzfSpinner' },
  }
end

return { configure = configure }
