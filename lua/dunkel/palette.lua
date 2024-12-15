local copy      = require('dunkel.util').copy
local hsv       = require('dunkel.hsv')
local kontrast  = require('dunkel.palette.kontrast')
local normal    = require('dunkel.palette.normal')

local Palette   = {}
Palette.__index = Palette

local function new(palette)
  return setmetatable(palette, Palette)
end

function Palette:adjust_h(value)
  local adjusted = setmetatable({}, Palette)

  -- TODO: what happens if one of the values max out?
  -- The relationship between the colors won't be the same.
  -- Maybe not a problem, we'll see
  for k, v in pairs(self) do
    adjusted[k] = v:adjust_h(value)
  end

  return adjusted
end

function Palette:adjust_s(value)
  local adjusted = setmetatable({}, Palette)

  -- TODO: what happens if one of the values max out?
  -- The relationship between the colors won't be the same.
  -- Maybe not a problem, we'll see
  for k, v in pairs(self) do
    adjusted[k] = v:adjust_s(value)
  end

  return adjusted
end

function Palette:adjust_v(value)
  local adjusted = setmetatable({}, Palette)

  -- TODO: what happens if one of the values max out?
  -- The relationship between the colors won't be the same.
  -- Maybe not a problem, we'll see
  for k, v in pairs(self) do
    adjusted[k] = v:adjust_v(value)
  end

  return adjusted
end

function Palette:adjust(adjust)
  local adjusted = copy(self)

  adjust(adjusted)

  return adjusted
end

local function resolve(settings)
  if settings.kontrast then
    if settings.dark_mode then
      return kontrast.dark
    else
      return kontrast.light
    end
  else
    if settings.dark_mode then
      return normal.dark
    else
      return normal.light
    end
  end
end

return {
  resolve = resolve,
}
