local new = function(theme_hsv)
  local theme_rgb = {}
  local theme_color_256 = {}
  for name, value in pairs(theme_hsv) do
    theme_rgb[name] = value:rgb()
    theme_color_256[name] = value.fallback_256_color
  end

  local theme_hex = {}
  for name, value in pairs(theme_rgb) do
    theme_hex[name] = value:hex()
  end

  return {
    hsv = theme_hsv,
    rgb = theme_rgb,
    hex = theme_hex,
    color_256 = theme_color_256,
  }
end

local dark = function(palette)
  local theme_hsv = {
    background       = palette.background,
    background_dark  = palette.background_dark,
    background_light = palette.background_light,
    contrast         = palette.contrast,
    contrast_light   = palette.contrast_light,
    foreground       = palette.foreground,
    gray             = palette.gray,
    green            = palette.green,
    orange           = palette.orange,
    purple           = palette.purple,
    red              = palette.red,
  }

  return new(theme_hsv)
end

local light = function(palette)
  local theme_hsv = {
    background       = palette.background,
    background_dark  = palette.background_light,
    background_light = palette.background_dark,
    contrast         = palette.contrast,
    contrast_light   = palette.contrast_light,
    foreground       = palette.foreground,
    gray             = palette.gray,
    green            = palette.green,
    orange           = palette.orange,
    purple           = palette.purple,
    red              = palette.red,
  }

  return new(theme_hsv)
end

return { dark = dark, light = light }
