local function new(settings)
  if settings.dark_mode then
    return {
      background       = settings.palette.background:rgb():hex(),
      background_dark  = settings.palette.background_dark:rgb():hex(),
      background_light = settings.palette.background_light:rgb():hex(),
      contrast         = settings.palette.contrast:rgb():hex(),
      contrast_light   = settings.palette.contrast_light:rgb():hex(),
      foreground       = settings.palette.foreground:rgb():hex(),
      gray             = settings.palette.gray:rgb():hex(),
      green            = settings.palette.green:rgb():hex(),
      orange           = settings.palette.orange:rgb():hex(),
      red              = settings.palette.red:rgb():hex(),
    }
  else
    return {
      background       = settings.palette.background:rgb():hex(),
      background_dark  = settings.palette.background_light:rgb():hex(),
      background_light = settings.palette.background_dark:rgb():hex(),
      contrast         = settings.palette.contrast:rgb():hex(),
      contrast_light   = settings.palette.contrast_light:rgb():hex(),
      foreground       = settings.palette.foreground:rgb():hex(),
      gray             = settings.palette.gray:rgb():hex(),
      green            = settings.palette.green:rgb():hex(),
      orange           = settings.palette.orange:rgb():hex(),
      red              = settings.palette.red:rgb():hex(),
    }
  end
end

return { new = new }
