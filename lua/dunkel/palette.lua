local hsv          = require('dunkel.hsv')
local copy         = require('dunkel.util').copy

local Palette      = {}
Palette.__index    = Palette

local light_offset = 12.5
local dark_offset  = 2.8

local function color_shades(color)
  return
      color:adjust_v(dark_offset),
      color,
      color:adjust_v(light_offset)
end

local
background_dark,
background,
background_light = color_shades(hsv.new(hsv.h(0), hsv.s(0), hsv.v(15.7)))
local
blue_dark,
blue,
blue_light       = color_shades(hsv.new(hsv.h(208), hsv.s(8.5), hsv.v(78.4)))
local
foreground_dark,
foreground,
foreground_light = color_shades(hsv.new(hsv.h(36), hsv.s(28.3), hsv.v(87.5)))
local
gray_dark,
gray,
gray_light       = color_shades(hsv.new(hsv.h(0), hsv.s(0), hsv.v(56.5)))
local
green_dark,
green,
green_light      = color_shades(hsv.new(hsv.h(96), hsv.s(19.1), hsv.v(76.1)))
local
magenta_light,
magenta,
magenta_dark     = color_shades(hsv.new(hsv.h(320), hsv.s(11.9), hsv.v(78.8)))
local
orange_light,
orange,
orange_dark      = color_shades(hsv.new(hsv.h(15), hsv.s(36.3), hsv.v(87.5)))
local
red_dark,
red,
red_light        = color_shades(hsv.new(hsv.h(7), hsv.s(36.3), hsv.v(87.5)))
local
teal_dark,
teal,
teal_light       = color_shades(hsv.new(hsv.h(165), hsv.s(15.6), hsv.v(78)))
local
white_dark,
white,
white_light      = color_shades(hsv.new(hsv.h(45), hsv.s(10), hsv.v(78.8)))
local
yellow_dark,
yellow,
yellow_light     = color_shades(hsv.new(hsv.h(38), hsv.s(26.5), hsv.v(87.5)))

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

return new({
  background = background,
  background_dark = background_dark,
  background_light = background_light,
  blue = blue,
  blue_dark = blue_dark,
  blue_light = blue_light,
  foreground = foreground,
  foreground_dark = foreground_dark,
  foreground_light = foreground_light,
  gray = gray,
  gray_dark = gray_dark,
  gray_light = gray_light,
  green = green,
  green_dark = green_dark,
  green_light = green_light,
  magenta = magenta,
  magenta_dark = magenta_dark,
  magenta_light = magenta_light,
  orange = orange,
  orange_dark = orange_dark,
  orange_light = orange_light,
  red = red,
  red_dark = red_dark,
  red_light = red_light,
  teal = teal,
  teal_dark = teal_dark,
  teal_light = teal_light,
  white = white,
  white_dark = white_dark,
  white_light = white_light,
  yellow = yellow,
  yellow_dark = yellow_dark,
  yellow_light = yellow_light,
})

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
