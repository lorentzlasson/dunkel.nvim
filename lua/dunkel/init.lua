return {
  load = function()
    vim.cmd [[ hi clear            ]]
    vim.cmd [[ colorscheme default ]]
    vim.cmd [[ set background=dark ]]

    local background        = '#282828'
    local blue              = '#b7c0c8'
    local foreground        = '#dfc6a0'
    local gray              = '#909090'
    local green             = '#acc29d'
    local magenta           = '#c9b1c1'
    local red               = '#df978e'
    local teal              = '#a8c7bf'
    local white             = '#c9c4b5'
    local yellow            = '#dfc9a4'

    local search_background = '#484848'
    local search_foreground = '#eeeeee'

    vim.api.nvim_set_hl(0, 'Added',                              { fg = green                                     })
    vim.api.nvim_set_hl(0, 'Changed',                            { fg = teal                                      })
    vim.api.nvim_set_hl(0, 'Comment',                            { fg = gray                                      })
    vim.api.nvim_set_hl(0, 'Constant',                           { fg = white                                     })
    vim.api.nvim_set_hl(0, 'CurSearch',                          { bg = search_background                         })
    vim.api.nvim_set_hl(0, 'Delimiter',                          { fg = red                                       })

    vim.api.nvim_set_hl(0, 'DiagnosticError',                    { fg = red                                       })
    vim.api.nvim_set_hl(0, 'DiagnosticHint',                     { fg = gray                                      })
    vim.api.nvim_set_hl(0, 'DiagnosticInfo',                     { fg = white                                     })
    vim.api.nvim_set_hl(0, 'DiagnosticOk',                       { fg = green                                     })
    vim.api.nvim_set_hl(0, 'DiagnosticWarn',                     { fg = foreground,                               })

    vim.api.nvim_set_hl(0, 'DiagnosticSignError',                { fg = red                                       })
    vim.api.nvim_set_hl(0, 'DiagnosticSignHint',                 { fg = gray                                      })
    vim.api.nvim_set_hl(0, 'DiagnosticSignInfo',                 { fg = white                                     })
    vim.api.nvim_set_hl(0, 'DiagnosticSignOk',                   { fg = green                                     })
    vim.api.nvim_set_hl(0, 'DiagnosticSignWarn',                 { fg = foreground                                })

    vim.api.nvim_set_hl(0, 'DiagnosticUnderlineError',           { sp = background, underline = false             })
    vim.api.nvim_set_hl(0, 'DiagnosticUnderlineHint',            { sp = background, underline = false             })
    vim.api.nvim_set_hl(0, 'DiagnosticUnderlineInfo',            { sp = background, underline = false             })
    vim.api.nvim_set_hl(0, 'DiagnosticUnderlineOk',              { sp = background, underline = false             })
    vim.api.nvim_set_hl(0, 'DiagnosticUnderlineWarn',            { sp = background, underline = false             })

    vim.api.nvim_set_hl(0, 'DiffAdd',                            { bg = '#3f4639'                                 })
    vim.api.nvim_set_hl(0, 'DiffChange',                         { bg = '#394644'                                 })
    vim.api.nvim_set_hl(0, 'DiffDelete',                         { bg = '#463939'                                 })
    vim.api.nvim_set_hl(0, 'DiffText',                           { fg = magenta, bg = '#394644'                   })

    vim.api.nvim_set_hl(0, 'Directory',                          { fg = foreground                                })
    vim.api.nvim_set_hl(0, 'Error',                              { fg = red, bg = 'bg'                            })
    vim.api.nvim_set_hl(0, 'Function',                           { fg = green                                     })
    vim.api.nvim_set_hl(0, 'Identifier',                         { fg = foreground                                })
    vim.api.nvim_set_hl(0, 'ModeMsg',                            { fg = white                                     })
    vim.api.nvim_set_hl(0, 'MoreMsg',                            { fg = white                                     })
    vim.api.nvim_set_hl(0, 'Normal',                             { fg = foreground, bg = background               })
    vim.api.nvim_set_hl(0, 'NormalFloat',                        { fg = foreground                                })
    vim.api.nvim_set_hl(0, 'Operator',                           { fg = white                                     })
    vim.api.nvim_set_hl(0, 'PreProc',                            { fg = red                                       })
    vim.api.nvim_set_hl(0, 'Question',                           { fg = foreground                                })
    vim.api.nvim_set_hl(0, 'QuickFixLine',                       { fg = red                                       })
    vim.api.nvim_set_hl(0, 'Search',                             { fg = search_foreground, bg = search_background })
    vim.api.nvim_set_hl(0, 'Special',                            { fg = red                                       })
    vim.api.nvim_set_hl(0, 'Statement',                          { fg = red                                       })
    vim.api.nvim_set_hl(0, 'StatusLine',                         { fg = foreground                                })
    vim.api.nvim_set_hl(0, 'String',                             { fg = white                                     })
    vim.api.nvim_set_hl(0, 'Title',                              { fg = foreground                                })
    vim.api.nvim_set_hl(0, 'Todo',                               { fg = foreground                                })
    vim.api.nvim_set_hl(0, 'Type',                               { fg = green                                     })
    vim.api.nvim_set_hl(0, 'WarningMsg',                         { fg = foreground                                })
    vim.api.nvim_set_hl(0, 'FloatBorder',                        { fg = gray                                      })

    vim.api.nvim_set_hl(0, '@_label',                            { fg = blue                                      })
    vim.api.nvim_set_hl(0, '@_url',                              { fg = magenta                                   })
    vim.api.nvim_set_hl(0, '@function.call.bash',                { fg = green                                     })
    vim.api.nvim_set_hl(0, '@function.call.sql',                 { fg = green                                     })
    vim.api.nvim_set_hl(0, '@function.make',                     { fg = red                                       })
    vim.api.nvim_set_hl(0, '@lsp.mod.defaultLibrary.lua',        { fg = red                                       })
    vim.api.nvim_set_hl(0, '@lsp.type.macro.rust',               { fg = green                                     })
    vim.api.nvim_set_hl(0, '@lsp.type.enumMember.rust',          { fg = foreground })

    vim.api.nvim_set_hl(0, '@markup.heading.1.markdown',         { fg = red                                       })
    vim.api.nvim_set_hl(0, '@markup.heading.2.markdown',         { fg = green                                     })
    vim.api.nvim_set_hl(0, '@markup.link.label.markdown_inline', { fg = blue                                      })
    vim.api.nvim_set_hl(0, '@markup.link.markdown_inline',       { fg = magenta                                   })

    vim.api.nvim_set_hl(0, '@module.go',                         { fg = foreground                                })
    vim.api.nvim_set_hl(0, '@type.css',                          { fg = red                                       })
    vim.api.nvim_set_hl(0, '@variable',                          { fg = foreground                                })

    vim.api.nvim_set_hl(0, 'GitGutterAdd',                       { fg = green                                     })
    vim.api.nvim_set_hl(0, 'GitGutterChange',                    { fg = magenta                                   })
    vim.api.nvim_set_hl(0, 'GitGutterDelete',                    { fg = red                                       })

    vim.api.nvim_set_hl(0, 'NvimTreeFolderIcon',                 { fg = blue })
    vim.api.nvim_set_hl(0, 'NvimTreeGitDirtyIcon',               { fg = magenta                                   })
  end
}
