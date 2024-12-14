local hsv              = require('dunkel.hsv')

local background       = hsv.new(hsv.h(0), hsv.s(0), hsv.v(15.7))
local background_dark  = hsv.new(hsv.h(0), hsv.s(0), hsv.v(12.5))
local background_light = hsv.new(hsv.h(0), hsv.s(0), hsv.v(18.8))
local contrast         = hsv.new(hsv.h(44), hsv.s(10), hsv.v(85.9))
local contrast_light   = hsv.new(hsv.h(44), hsv.s(9.7), hsv.v(88.6))
local foreground       = hsv.new(hsv.h(36), hsv.s(28.3), hsv.v(87.5))
local gray             = hsv.new(hsv.h(0), hsv.s(0), hsv.v(56.5))
local green            = hsv.new(hsv.h(94), hsv.s(19.1), hsv.v(76.1))
local orange           = hsv.new(hsv.h(25), hsv.s(37.8), hsv.v(85.1))
local red              = hsv.new(hsv.h(7), hsv.s(36.3), hsv.v(87.5))

return {
  background       = background,
  background_dark  = background_dark,
  background_light = background_light,
  contrast         = contrast,
  contrast_light   = contrast_light,
  foreground       = foreground,
  gray             = gray,
  green            = green,
  orange           = orange,
  red              = red,
}
