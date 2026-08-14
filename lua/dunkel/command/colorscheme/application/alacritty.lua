local create_color = function(name, color)
  return string.format("%s = '%s'", name, color)
end

local create_colors = function(theme)
  return {
    create_color('black', theme.hex.background_dark),
    create_color('blue', theme.hex.contrast_light),
    create_color('cyan', theme.hex.contrast_light),
    create_color('green', theme.hex.green),
    create_color('magenta', theme.hex.purple),
    create_color('red', theme.hex.red),
    create_color('white', theme.hex.contrast),
    create_color('yellow', theme.hex.orange),
  }
end

local create_bright_colors = function(theme)
  return {
    create_color('black', theme.hex.gray),
    create_color('blue', theme.hex.contrast_light),
    create_color('cyan', theme.hex.contrast_light),
    create_color('green', theme.hex.green),
    create_color('magenta', theme.hex.purple),
    create_color('red', theme.hex.red),
    create_color('white', theme.hex.contrast),
    create_color('yellow', theme.hex.orange),
  }
end

local generate = function(theme)
  local colors = table.concat(create_colors(theme), '\n')
  local bright_colors = table.concat(create_bright_colors(theme), '\n')

  print('[colors]\n')
  print(
    string.format(
      "selection = { background = '%s', text = '%s' }\n",
      theme.hex.gray,
      theme.hex.background_dark
    )
  )
  print('\n')

  print('[colors.bright]\n')
  print(bright_colors)
  print('\n')

  print('[colors.normal]\n')
  print(colors)
  print('\n')

  print('[colors.primary]\n')
  print(create_color('background', theme.hex.background), '\n')
  print(create_color('foreground', theme.hex.foreground), '\n')
  print('\n')

  print('[colors.search]\n')
  print(
    string.format(
      "matches = { background = '%s', foreground = '%s' }\n",
      theme.hex.gray,
      theme.hex.background_dark
    )
  )
  print(
    string.format(
      "focused_match = { background = '%s', foreground = '%s' }\n",
      theme.hex.contrast,
      theme.hex.background_dark
    )
  )
  print('\n')
end

return { generate = generate }
