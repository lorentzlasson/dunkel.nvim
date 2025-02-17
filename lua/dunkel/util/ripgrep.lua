local bg = function(color, type)
  return string.format(
    "--colors=%s:bg:%s,%s,%s",
    type,
    color.r.value,
    color.g.value,
    color.b.value
  )
end

local bold = function(type)
  return string.format("--colors=%s:style:bold", type)
end

local clear = function(type)
  return string.format("--colors=%s:none", type)
end

local fg = function(color, type)
  return string.format(
    "--colors=%s:fg:%s,%s,%s",
    type,
    color.r.value,
    color.g.value,
    color.b.value
  )
end

local underline = function(type)
  return string.format("--colors=%s:style:underline", type)
end

local clear_all = function()
  return {
    clear('column'),
    clear('line'),
    clear('line'),
    clear('match'),
  }
end

local line = function(theme)
  return {
    bg(theme.background, 'line'),
    fg(theme.red, 'line')
  }
end

local match = function(theme)
  return {
    bg(theme.background, 'match'),
    bold('match'),
    fg(theme.contrast, 'match'),
    underline('match'),
  }
end

local path = function(theme)
  return {
    bg(theme.background, 'path'),
    fg(theme.red, 'path')
  }
end

return {
  bg        = bg,
  bold      = bold,
  clear     = clear,
  clear_all = clear_all,
  fg        = fg,
  line      = line,
  match     = match,
  path      = path,
  underline = underline,
}
