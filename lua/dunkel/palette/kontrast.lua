local hsv              = require('dunkel.hsv')

local background       = hsv.new(hsv.h(0), hsv.s(0), hsv.v(9.4))
local background_light = hsv.new(hsv.h(0), hsv.s(0), hsv.v(11.4))
local blue             = hsv.new(hsv.h(208), hsv.s(8.5), hsv.v(78.4))
local foreground       = hsv.new(hsv.h(36), hsv.s(32.3), hsv.v(89.5))
local gray             = hsv.new(hsv.h(0), hsv.s(0), hsv.v(59.5))
local green            = hsv.new(hsv.h(96), hsv.s(25), hsv.v(79.1))
local magenta          = hsv.new(hsv.h(320), hsv.s(11.9), hsv.v(78.8))
local orange           = hsv.new(hsv.h(15), hsv.s(36.3), hsv.v(87.5))
local red              = hsv.new(hsv.h(7), hsv.s(42.3), hsv.v(87.5))
local teal             = hsv.new(hsv.h(165), hsv.s(15.6), hsv.v(78))
local white            = hsv.new(hsv.h(45), hsv.s(10), hsv.v(85.8))
local white_light      = hsv.new(hsv.h(0), hsv.s(0), hsv.v(93.3))
local yellow           = hsv.new(hsv.h(38), hsv.s(29.5), hsv.v(87.5))

return {
  background       = background,
  background_light = background_light,
  blue             = blue,
  foreground       = foreground,
  gray             = gray,
  green            = green,
  magenta          = magenta,
  red              = red,
  teal             = teal,
  white            = white,
  white_light      = white_light,
  yellow           = yellow,
}
