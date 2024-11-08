return {
  load = function()
    vim.cmd [[ hi clear ]]
    vim.cmd [[ colorscheme default ]]
    vim.cmd [[ set background=dark ]]

    local blue              = '#adc1d1'
    local foreground        = '#e5c79a'
    local gray              = '#909090'
    local green             = '#9DC29D'
    local magenta           = '#C7A9B5'
    local pink              = '#DDC5CA'
    local red               = '#df978e'
    local white             = '#bebebe'

    local search_foreground = '#eeeeee'
    local search_background = '#484848'

    vim.api.nvim_set_hl(0, "Comment",                     { fg = gray                                      })
    vim.api.nvim_set_hl(0, "Constant",                    { fg = red                                       })
    vim.api.nvim_set_hl(0, "CurSearch",                   { bg = search_background                         })
    vim.api.nvim_set_hl(0, "Delimiter",                   { fg = white                                     })
    vim.api.nvim_set_hl(0, "DiagnosticHint",              { fg = gray                                      })
    vim.api.nvim_set_hl(0, "DiagnosticInfo",              { fg = foreground                                })
    vim.api.nvim_set_hl(0, "DiagnosticWarn",              { fg = red                                       })
    vim.api.nvim_set_hl(0, "DiffDelete",                  { fg = foreground                                })
    vim.api.nvim_set_hl(0, "Directory",                   { fg = foreground                                })
    vim.api.nvim_set_hl(0, "Function",                    { fg = foreground                                })
    vim.api.nvim_set_hl(0, "Identifier",                  { fg = pink                                      })
    vim.api.nvim_set_hl(0, "Normal",                      { fg = foreground                                })
    vim.api.nvim_set_hl(0, "NormalFloat",                 { fg = foreground                                })
    vim.api.nvim_set_hl(0, "PreProc",                     { fg = red                                       })
    vim.api.nvim_set_hl(0, "Question",                    { fg = foreground                                })
    vim.api.nvim_set_hl(0, "Search",                      { fg = search_foreground, bg = search_background })
    vim.api.nvim_set_hl(0, "Special",                     { fg = red                                       })
    vim.api.nvim_set_hl(0, "Statement",                   { fg = red                                       })
    vim.api.nvim_set_hl(0, "StatusLine",                  { fg = foreground                                })
    vim.api.nvim_set_hl(0, "String",                      { fg = foreground                                })
    vim.api.nvim_set_hl(0, "Title",                       { fg = foreground                                })
    vim.api.nvim_set_hl(0, "Todo",                        { fg = foreground                                })
    vim.api.nvim_set_hl(0, "Type",                        { fg = green                                     })
    vim.api.nvim_set_hl(0, "WarningMsg",                  { fg = foreground                                })
    vim.api.nvim_set_hl(0, 'FloatBorder',                 { fg = gray                                      })

    vim.api.nvim_set_hl(0, "@function.call.sql",          { fg = green                                     })
    vim.api.nvim_set_hl(0, "@lsp.mod.defaultLibrary.lua", { fg = red                                       })
    vim.api.nvim_set_hl(0, "@module.go",                  { fg = foreground                                })
    vim.api.nvim_set_hl(0, "@property.toml",              { fg = red                                       })
    vim.api.nvim_set_hl(0, "@variable",                   { fg = blue                                      })
    vim.api.nvim_set_hl(0, "@variable.member.go",         { fg = blue                                      })

    vim.api.nvim_set_hl(0, "GitGutterAdd",                { fg = foreground                                })
    vim.api.nvim_set_hl(0, "GitGutterChange",             { fg = foreground                                })
    vim.api.nvim_set_hl(0, "GitGutterDelete",             { fg = foreground                                })

    vim.api.nvim_set_hl(0, "NvimTreeFolderIcon",          { fg = blue                                      })
    vim.api.nvim_set_hl(0, "NvimTreeGitDirtyIcon",        { fg = magenta                                   })
  end
}
