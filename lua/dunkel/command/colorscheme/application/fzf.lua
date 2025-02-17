local color_argument = function(name, value)
  return string.format('  --color=%s:%s \\\n', name, value)
end

local map_to_fzf = function(theme)
  return {
    ['bg']        = theme.hex.background,
    ['bg+']       = theme.hex.background,
    ['border']    = theme.hex.foreground,
    ['fg']        = theme.hex.foreground,
    ['fg+']       = theme.hex.foreground,
    ['gutter']    = theme.hex.background,
    ['header']    = theme.hex.foreground,
    ['hl']        = theme.hex.red,
    ['hl+']       = theme.hex.red,
    ['info']      = theme.hex.foreground,
    ['marker']    = theme.hex.red,
    ['pointer']   = theme.hex.red,
    ['prompt']    = theme.hex.foreground,
    ['query']     = theme.hex.foreground,
    ['scrollbar'] = theme.hex.foreground,
    ['separator'] = theme.hex.foreground,
    ['spinner']   = theme.hex.red,
  }
end

local generate = function(theme)
  local fzf_colors = map_to_fzf(theme)

  local color_arguments = ''
  for name, value in pairs(fzf_colors) do
    color_arguments = color_arguments .. color_argument(name, value)
  end

  local result = string.format('export FZF_DEFAULT_OPTS="$FZF_DEFAULT_OPTS \\\n%s"\n', color_arguments)
  print(result)
end

return { generate = generate }
