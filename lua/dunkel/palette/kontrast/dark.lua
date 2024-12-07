local hsv              = require('dunkel.hsv')

local background       = hsv.new(hsv.h(0), hsv.s(0), hsv.v(9.4))
local background_light = hsv.new(hsv.h(0), hsv.s(0), hsv.v(11.4))
local foreground       = hsv.new(hsv.h(36), hsv.s(32.3), hsv.v(89.5))
local gray             = hsv.new(hsv.h(0), hsv.s(0), hsv.v(59.5))
local green            = hsv.new(hsv.h(96), hsv.s(25), hsv.v(79.1))
local orange           = hsv.new(hsv.h(22), hsv.s(42), hsv.v(89.5))
local red              = hsv.new(hsv.h(7), hsv.s(42.3), hsv.v(87.5))
local white            = hsv.new(hsv.h(45), hsv.s(10), hsv.v(85.8))
local white_light      = hsv.new(hsv.h(0), hsv.s(0), hsv.v(93.3))

return {
  background       = background,
  background_light = background_light,
  foreground       = foreground,
  gray             = gray,
  orange           = orange,
  green            = green,
  red              = red,
  white            = white,
  white_light      = white_light,
}
