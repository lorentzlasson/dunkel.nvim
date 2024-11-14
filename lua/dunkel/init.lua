return {
  load = function()
    vim.cmd [[ hi clear            ]]
    vim.cmd [[ colorscheme default ]]
    vim.cmd [[ set background=dark ]]

    local background_dark   = '#242424'
    local blue              = '#adc1d1'
    local foreground        = '#e5c79a'
    local gray              = '#909090'
    local green             = '#9dc29d'
    local magenta           = '#c7a9b5'
    local red               = '#df978e'
    local teal              = '#a8c7bf'
    local white             = '#d4d0c4'
    local yellow            = '#dfc9a4'

    local search_foreground = '#eeeeee'
    local search_background = '#484848'

    vim.api.nvim_set_hl(0, "Added",                              { fg = green                                     })
    vim.api.nvim_set_hl(0, "Changed",                            { fg = teal                                      })
    vim.api.nvim_set_hl(0, "Comment",                            { fg = gray                                      })
    vim.api.nvim_set_hl(0, "Constant",                           { fg = red                                       })
    vim.api.nvim_set_hl(0, "CurSearch",                          { bg = search_background                         })
    vim.api.nvim_set_hl(0, "Delimiter",                          { fg = white                                     })
    vim.api.nvim_set_hl(0, "DiagnosticHint",                     { fg = gray                                      })
    vim.api.nvim_set_hl(0, "DiagnosticInfo",                     { fg = foreground                                })
    vim.api.nvim_set_hl(0, "DiagnosticOk",                       { fg = green                                     })
    vim.api.nvim_set_hl(0, "DiagnosticWarn",                     { fg = yellow                                    })
    vim.api.nvim_set_hl(0, "DiffAdd",                            { fg = green, bg = background_dark               })
    vim.api.nvim_set_hl(0, "DiffChange",                         { fg = magenta, bg = background_dark             })
    vim.api.nvim_set_hl(0, "DiffDelete",                         { fg = red, bg = background_dark                 })
    vim.api.nvim_set_hl(0, "DiffText",                           { fg = yellow, bg = background_dark              })
    vim.api.nvim_set_hl(0, "Directory",                          { fg = foreground                                })
    vim.api.nvim_set_hl(0, "Error",                              { fg = red, bg = 'bg'                            })
    vim.api.nvim_set_hl(0, "Function",                           { fg = foreground                                })
    vim.api.nvim_set_hl(0, "Identifier",                         { fg = foreground                                })
    vim.api.nvim_set_hl(0, "ModeMsg",                            { fg = blue                                      })
    vim.api.nvim_set_hl(0, "MoreMsg",                            { fg = blue                                      })
    vim.api.nvim_set_hl(0, "Normal",                             { fg = foreground                                })
    vim.api.nvim_set_hl(0, "NormalFloat",                        { fg = foreground                                })
    vim.api.nvim_set_hl(0, "PreProc",                            { fg = blue                                      })
    vim.api.nvim_set_hl(0, "Question",                           { fg = foreground                                })
    vim.api.nvim_set_hl(0, "QuickFixLine",                       { fg = red                                       })
    vim.api.nvim_set_hl(0, "Search",                             { fg = search_foreground, bg = search_background })
    vim.api.nvim_set_hl(0, "Special",                            { fg = red                                       })
    vim.api.nvim_set_hl(0, "Statement",                          { fg = red                                       })
    vim.api.nvim_set_hl(0, "StatusLine",                         { fg = foreground                                })
    vim.api.nvim_set_hl(0, "String",                             { fg = white                                     })
    vim.api.nvim_set_hl(0, "Title",                              { fg = foreground                                })
    vim.api.nvim_set_hl(0, "Todo",                               { fg = foreground                                })
    vim.api.nvim_set_hl(0, "Type",                               { fg = green                                     })
    vim.api.nvim_set_hl(0, "WarningMsg",                         { fg = foreground                                })
    vim.api.nvim_set_hl(0, 'FloatBorder',                        { fg = gray                                      })

    vim.api.nvim_set_hl(0, "@_label",                            { fg = red                                       })
    vim.api.nvim_set_hl(0, "@_url",                              { fg = blue                                      })
    vim.api.nvim_set_hl(0, "@constructor.lua",                   { fg = white                                     })
    vim.api.nvim_set_hl(0, "@function.call.bash",                { fg = green                                     })
    vim.api.nvim_set_hl(0, "@function.call.sql",                 { fg = green                                     })
    vim.api.nvim_set_hl(0, "@function.make",                     { fg = red                                       })
    vim.api.nvim_set_hl(0, "@lsp.mod.defaultLibrary.lua",        { fg = red                                       })
    vim.api.nvim_set_hl(0, "@lsp.mod.defaultLibrary.lua",        { fg = red                                       })
    vim.api.nvim_set_hl(0, "@markup.heading.1.markdown",         { fg = red                                       })
    vim.api.nvim_set_hl(0, "@markup.heading.2.markdown",         { fg = blue                                      })
    vim.api.nvim_set_hl(0, "@markup.link.label.markdown_inline", { fg = green                                     })
    vim.api.nvim_set_hl(0, "@markup.link.markdown_inline",       { fg = blue                                      })
    vim.api.nvim_set_hl(0, "@module.go",                         { fg = foreground                                })
    vim.api.nvim_set_hl(0, "@property.toml",                     { fg = red                                       })
    vim.api.nvim_set_hl(0, "@type.css",                          { fg = red                                       })
    vim.api.nvim_set_hl(0, "@variable",                          { fg = blue                                      })
    vim.api.nvim_set_hl(0, "@variable.member.go",                { fg = blue                                      })

    vim.api.nvim_set_hl(0, "GitGutterAdd",                       { fg = green                                     })
    vim.api.nvim_set_hl(0, "GitGutterChange",                    { fg = blue                                      })
    vim.api.nvim_set_hl(0, "GitGutterDelete",                    { fg = red                                       })

    vim.api.nvim_set_hl(0, "NvimTreeFolderIcon",                 { fg = blue                                      })
    vim.api.nvim_set_hl(0, "NvimTreeGitDirtyIcon",               { fg = magenta                                   })
  end
}
