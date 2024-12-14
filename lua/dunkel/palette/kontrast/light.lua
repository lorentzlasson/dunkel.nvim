local hsv              = require('dunkel.hsv')

local background       = hsv.new(hsv.h(36), hsv.s(11.3), hsv.v(93.3))
local background_dark  = hsv.new(hsv.h(36), hsv.s(11.3), hsv.v(89.8))
local background_light = hsv.new(hsv.h(36), hsv.s(11.3), hsv.v(96.3))
local foreground       = hsv.new(hsv.h(0), hsv.s(0), hsv.v(6.7))
local gray             = hsv.new(hsv.h(0), hsv.s(0), hsv.v(45.1))
local green            = hsv.new(hsv.h(94), hsv.s(87.9), hsv.v(35.7))
local orange           = hsv.new(hsv.h(22), hsv.s(91.8), hsv.v(72.2))
local red              = hsv.new(hsv.h(7), hsv.s(98.1), hsv.v(62.7))
local white            = hsv.new(hsv.h(7), hsv.s(85.2), hsv.v(50.2))
local white_light      = hsv.new(hsv.h(7), hsv.s(85.2), hsv.v(54.2))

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
