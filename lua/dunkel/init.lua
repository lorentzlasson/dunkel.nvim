return {
  load = function()
    vim.cmd [[ hi clear ]]
    vim.cmd [[ colorscheme default ]]
    vim.cmd [[ set background=dark ]]

    local background       = '#282828'
    local background_dark  = '#202020'
    local background_light = '#383838'

    local foreground       = '#dfbf8e'
    local foreground_dark  = '#d4a866'
    local foreground_light = '#ead6b6'

    local blue             = '#97b3c9'
    local blue_dark        = '#759ab8'
    local blue_light       = '#b9ccda'

    local green            = '#93b18f'
    local green_dark       = '#769c71'
    local green_light      = '#b0c6ad'

    local red              = '#df978e'
    local red_dark         = '#d47266'
    local red_light        = '#eabcb6'

    local yellow           = '#babc8a'
    local yellow_dark      = '#a7a96a'
    local yellow_light     = '#cdcfaa'

    local magenta          = '#cb97ac'
    local magenta_dark     = '#ba7591'
    local magenta_light    = '#dcb9c7'

    local purple           = '#b69cc1'
    local purple_dark      = '#9f7dad'
    local purple_light     = '#cdbbd5'

    local cyan             = '#adbfc1'
    local cyan_dark        = '#90a8ab'
    local cyan_light       = '#cad6d7'

    local white            = '#bebebe'
    local gray             = '#909090'
    local black            = '#1a1a1a'

    vim.api.nvim_set_hl(0, "Comment", { fg = gray })
    vim.api.nvim_set_hl(0, "Constant", { fg = purple })
    vim.api.nvim_set_hl(0, "Delimiter", { fg = white })
    vim.api.nvim_set_hl(0, "DiagnosticHint", { fg = cyan })
    vim.api.nvim_set_hl(0, "DiagnosticInfo", { fg = blue })
    vim.api.nvim_set_hl(0, "DiagnosticWarn", { fg = red })
    vim.api.nvim_set_hl(0, "DiffDelete", { fg = red })
    vim.api.nvim_set_hl(0, "Directory", { fg = blue })
    vim.api.nvim_set_hl(0, "Function", { fg = blue })
    vim.api.nvim_set_hl(0, "Identifier", { fg = magenta })
    vim.api.nvim_set_hl(0, "Normal", { fg = foreground, bg = background })
    vim.api.nvim_set_hl(0, "NormalFloat", { fg = foreground, bg = background })
    vim.api.nvim_set_hl(0, "Question", { fg = cyan })
    vim.api.nvim_set_hl(0, "Special", { fg = white })
    vim.api.nvim_set_hl(0, "Statement", { fg = red })
    vim.api.nvim_set_hl(0, "StatusLine", { fg = foreground, bg = background })
    vim.api.nvim_set_hl(0, "String", { fg = green })
    vim.api.nvim_set_hl(0, "Todo", { fg = cyan })
    vim.api.nvim_set_hl(0, "Type", { fg = blue })
    vim.api.nvim_set_hl(0, "WarningMsg", { fg = red })
    vim.api.nvim_set_hl(0, 'FloatBorder', { fg = gray, bg = background })

    vim.api.nvim_set_hl(0, "@variable", { fg = magenta })

    vim.api.nvim_set_hl(0, "GitGutterAdd", { fg = green })
    vim.api.nvim_set_hl(0, "GitGutterChange", { fg = purple })
    vim.api.nvim_set_hl(0, "GitGutterDelete", { fg = red })
  end
}
