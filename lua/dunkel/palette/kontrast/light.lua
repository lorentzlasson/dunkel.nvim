local hsv              = require('dunkel.hsv')

local background       = hsv.new(hsv.h(36), hsv.s(11.3), hsv.v(93.3))
local background_dark  = hsv.new(hsv.h(36), hsv.s(11.3), hsv.v(89.8))
local background_light = hsv.new(hsv.h(36), hsv.s(11.3), hsv.v(96.3))
local foreground       = hsv.new(hsv.h(0), hsv.s(0), hsv.v(6.7))
local gray             = hsv.new(hsv.h(0), hsv.s(0), hsv.v(45.1))
local green            = hsv.new(hsv.h(94), hsv.s(90.7), hsv.v(42.4))
local orange           = hsv.new(hsv.h(22), hsv.s(91.8), hsv.v(72.2))
local red              = hsv.new(hsv.h(7), hsv.s(91.6), hsv.v(65.5))
local white            = hsv.new(hsv.h(0), hsv.s(0), hsv.v(29.8))
local white_light      = hsv.new(hsv.h(0), hsv.s(0), hsv.v(32.9))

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
