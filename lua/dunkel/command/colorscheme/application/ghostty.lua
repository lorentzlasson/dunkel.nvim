local create_color = function(name, color)
  return string.format('%s = %s', name, color)
end

local create_palette_color = function(index, color)
  return string.format('palette = %d=%s', index, color)
end

local create_colors = function(theme)
  return {
    create_palette_color(0, theme.hex.background_dark),
    create_palette_color(1, theme.hex.red),
    create_palette_color(2, theme.hex.green),
    create_palette_color(3, theme.hex.orange),
    create_palette_color(4, theme.hex.contrast_light),
    create_palette_color(5, theme.hex.purple),
    create_palette_color(6, theme.hex.contrast_light),
    create_palette_color(7, theme.hex.contrast),
  }
end

local create_bright_colors = function(theme)
  return {
    create_palette_color(8, theme.hex.background_light),
    create_palette_color(9, theme.hex.red),
    create_palette_color(10, theme.hex.green),
    create_palette_color(11, theme.hex.orange),
    create_palette_color(12, theme.hex.contrast_light),
    create_palette_color(13, theme.hex.purple),
    create_palette_color(14, theme.hex.contrast_light),
    create_palette_color(15, theme.hex.contrast),
  }
end

local generate = function(theme)
  print(create_color('background', theme.hex.background))
  print(create_color('foreground', theme.hex.foreground))
  print('\n')

  print(table.concat(create_colors(theme), '\n'))
  print(table.concat(create_bright_colors(theme), '\n'))
  print('\n')

  print(create_color('selection-background', theme.hex.gray))
  print(create_color('selection-foreground', theme.hex.background_dark))
  print('\n')

  print(create_color('search-background', theme.hex.gray))
  print(create_color('search-foreground', theme.hex.background_dark))
  print(create_color('search-selected-background', theme.hex.contrast))
  print(create_color('search-selected-foreground', theme.hex.background_dark))
  print('\n')
end

return { generate = generate }
