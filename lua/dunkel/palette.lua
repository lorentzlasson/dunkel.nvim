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

return {
  normal = new(normal),
  kontrast = new(kontrast),
}

--return {
--  background        = '#282828',
--  blue              = '#b7c0c8',
--  foreground        = '#dfc6a0',
--  gray              = '#909090',
--  green             = '#acc29d',
--  magenta           = '#c9b1c1',
--  red               = '#df978e',
--  teal              = '#a8c7bf',
--  white             = '#c9c4b5',
--  white_bright      = '#eeeeee',
--  yellow            = '#dfc9a4',
--}
