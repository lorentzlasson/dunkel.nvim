local hsv              = require('dunkel.hsv')

local background       = hsv.new(hsv.h(36), hsv.s(28.3), hsv.v(87.5))
local background_dark  = hsv.new(hsv.h(36), hsv.s(28.3), hsv.v(84.5))
local background_light = hsv.new(hsv.h(36), hsv.s(28.3), hsv.v(90.5))
local foreground       = hsv.new(hsv.h(0), hsv.s(0), hsv.v(27.1))
local gray             = hsv.new(hsv.h(0), hsv.s(0), hsv.v(47.8))
local green            = hsv.new(hsv.h(114), hsv.s(41.5), hsv.v(41.6))
local orange           = hsv.new(hsv.h(25), hsv.s(80.6), hsv.v(78.8))
local red              = hsv.new(hsv.h(7), hsv.s(58.1), hsv.v(62.7))
local white            = hsv.new(hsv.h(0), hsv.s(0), hsv.v(24.7))
local white_light      = hsv.new(hsv.h(0), hsv.s(0), hsv.v(27.7))

return {
  background       = background,
  background_dark  = background_dark,
  background_light = background_light,
  foreground       = foreground,
  gray             = gray,
  green            = green,
  orange           = orange,
  red              = red,
  white            = white,
  white_light      = white_light,
}
