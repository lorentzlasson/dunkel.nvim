local hi = function(group, value)
  value.force = true
  value.cterm = value.cterm or {}

  vim.api.nvim_set_hl(0, group, value)
end

local function configure(settings)
  vim.cmd.highlight('clear')

  hi('Added', { fg = settings.theme.green })
  hi('Changed', { fg = settings.theme.orange })
  hi('ColorColumn', { bg = settings.theme.background_dark })
  hi('Comment', { fg = settings.theme.gray })
  hi('Conceal', { fg = settings.theme.contrast, bg = settings.theme.background_dark })
  hi('Constant', { fg = settings.theme.contrast })
  hi('CurSearch', { fg = settings.theme.contrast, bg = settings.theme.background_light, bold = true, underline = true })
  hi('Cursor', { reverse = true })
  hi('CursorColumn', { bg = settings.theme.background_light })
  hi('CursorLine', { bg = settings.theme.background_light })
  hi('CursorLineNr', { fg = settings.theme.foreground })
  hi('Delimiter', { fg = settings.theme.red })

  hi('DiagnosticError', { fg = settings.theme.red })
  hi('DiagnosticHint', { fg = settings.theme.gray })
  hi('DiagnosticInfo', { fg = settings.theme.contrast })
  hi('DiagnosticOk', { fg = settings.theme.green })
  hi('DiagnosticWarn', { fg = settings.theme.orange, })

  hi('DiagnosticSignError', { fg = settings.theme.red })
  hi('DiagnosticSignHint', { fg = settings.theme.gray })
  hi('DiagnosticSignInfo', { fg = settings.theme.contrast })
  hi('DiagnosticSignOk', { fg = settings.theme.green })
  hi('DiagnosticSignWarn', { fg = settings.theme.orange })

  hi('DiagnosticUnderlineError', { sp = settings.theme.red, underline = true })
  hi('DiagnosticUnderlineHint', { sp = settings.theme.gray, underline = true })
  hi('DiagnosticUnderlineInfo', { sp = settings.theme.contrast, underline = true })
  hi('DiagnosticUnderlineOk', { sp = settings.theme.green, underline = true })
  hi('DiagnosticUnderlineWarn', { sp = settings.theme.orange, underline = true })

  hi('DiffAdd', { fg = settings.theme.green, bg = settings.theme.background_light })
  hi('DiffChange', { fg = settings.theme.orange, bg = settings.theme.background_light })
  hi('DiffDelete', { fg = settings.theme.red, bg = settings.theme.background_light })
  hi('DiffText', { fg = settings.theme.orange, bold = true })

  hi('Directory', { fg = settings.theme.foreground })
  hi('Error', { fg = settings.theme.red })
  hi('ErrorMsg', { fg = settings.theme.red })
  hi('FloatBorder', { fg = settings.theme.gray })
  hi('Folded', { fg = settings.theme.gray })
  hi('Function', { fg = settings.theme.green })
  hi('Identifier', { fg = settings.theme.foreground })
  hi('LineNr', { fg = settings.theme.gray })
  hi('MatchParen', { fg = settings.theme.contrast, bold = true })
  hi('ModeMsg', { fg = settings.theme.contrast })
  hi('MoreMsg', { fg = settings.theme.contrast })
  hi('NonText', { fg = settings.theme.gray })
  hi('Normal', { fg = settings.theme.foreground, bg = settings.theme.background })
  hi('NormalFloat', { bg = settings.theme.background })
  hi('Operator', { fg = settings.theme.contrast })
  hi('Pmenu', { bg = settings.theme.background_light })
  hi('PmenuSel', { bg = settings.theme.background, bold = true })
  hi('PmenuThumb', { bg = settings.theme.gray })
  hi('PreProc', { fg = settings.theme.red })
  hi('Question', { fg = settings.theme.foreground })
  hi('QuickFixLine', { fg = settings.theme.red })
  hi('Removed', { fg = settings.theme.red })
  hi('Search', { bg = settings.theme.gray, fg = settings.theme.background_dark, bold = true })
  hi('SignColumn', { fg = settings.theme.gray })
  hi('Special', { fg = settings.theme.red })
  hi('SpellBad', { sp = settings.theme.red, undercurl = true })
  hi('SpellCap', { sp = settings.theme.orange, undercurl = true })
  hi('SpellLocal', { sp = settings.theme.foreground, undercurl = true })
  hi('SpellRare', { sp = settings.theme.contrast, undercurl = true })
  hi('Statement', { fg = settings.theme.red })
  hi('StatusLine', { fg = settings.theme.foreground, bg = settings.theme.background_light, bold = true })
  hi('StatusLineNC', { fg = settings.theme.foreground, bg = settings.theme.background_light })
  hi('StatusLineTermNC', { fg = settings.theme.foreground, bg = settings.theme.background_light })
  hi('String', { fg = settings.theme.contrast })
  hi('TabLineSel', { fg = settings.theme.foreground, bg = settings.theme.background, bold = true })
  hi('Title', { fg = settings.theme.foreground })
  hi('Todo', { fg = settings.theme.foreground })
  hi('Type', { fg = settings.theme.green })
  hi('Visual', { bg = settings.theme.gray, fg = settings.theme.background })
  hi('WarningMsg', { fg = settings.theme.foreground })
  hi('WinBar', { fg = settings.theme.foreground, bg = settings.theme.background_light, bold = true })
  hi('WinBarNC', { fg = settings.theme.foreground, bg = settings.theme.background_light })

  hi('lCursor', { reverse = true })

  hi('@_label', { fg = settings.theme.orange })
  hi('@_url', { fg = settings.theme.orange })
  hi('@function.call.bash', { fg = settings.theme.green })
  hi('@function.call.sql', { fg = settings.theme.green })
  hi('@function.make', { fg = settings.theme.red })
  hi('@lsp.mod.defaultLibrary.lua', { fg = settings.theme.red })
  hi('@lsp.type.macro.rust', { fg = settings.theme.green })
  hi('@lsp.type.enumMember.rust', { fg = settings.theme.foreground })

  hi('@module.go', { fg = settings.theme.foreground })
  hi('@type.css', { fg = settings.theme.red })
  hi('@variable', { fg = settings.theme.foreground })

  hi('GitGutterAdd', { fg = settings.theme.green })
  hi('GitGutterChange', { fg = settings.theme.orange })
  hi('GitGutterDelete', { fg = settings.theme.red })

  hi('NvimTreeFolderIcon', { fg = settings.theme.orange })
  hi('NvimTreeGitDirtyIcon', { fg = settings.theme.orange })

  hi('DunkelFzfBg', { bg = settings.theme.background })
  hi('DunkelFzfBgPlus', { bg = settings.theme.background })
  hi('DunkelFzfBorder', { fg = settings.theme.foreground })
  hi('DunkelFzfFg', { fg = settings.theme.foreground })
  hi('DunkelFzfFgPlus', { fg = settings.theme.red })
  hi('DunkelFzfHeader', { fg = settings.theme.foreground })
  hi('DunkelFzfHl', { fg = settings.theme.red })
  hi('DunkelFzfHlPlus', { fg = settings.theme.red })
  hi('DunkelFzfInfo', { fg = settings.theme.foreground })
  hi('DunkelFzfMarker', { fg = settings.theme.red })
  hi('DunkelFzfPointer', { fg = settings.theme.red })
  hi('DunkelFzfPrompt', { fg = settings.theme.foreground })
  hi('DunkelFzfSpinner', { fg = settings.theme.red })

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
