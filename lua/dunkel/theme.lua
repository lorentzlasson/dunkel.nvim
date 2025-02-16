local Theme = {}
Theme.__index = Theme

local new = function(theme_hsv)
  local theme_rgb = {}
  for name, value in pairs(theme_hsv) do
    theme_rgb[name] = value:rgb()
  end

  local theme_hex = {}
  for name, value in pairs(theme_rgb) do
    theme_hex[name] = value:hex()
  end

  local theme = {
    hsv = theme_hsv,
    rgb = theme_rgb,
    hex = theme_hex
  }

  return setmetatable(theme, Theme)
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
    red              = palette.red,
  }

  return new(theme_hsv)
end

return { dark = dark, light = light }
