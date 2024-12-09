local hsv              = require('dunkel.hsv')

local background       = hsv.new(hsv.h(36), hsv.s(28.3), hsv.v(77.5))
local background_dark  = hsv.new(hsv.h(36), hsv.s(28.3), hsv.v(74.5))
local background_light = hsv.new(hsv.h(36), hsv.s(28.3), hsv.v(80.5))
local foreground       = hsv.new(hsv.h(0), hsv.s(0), hsv.v(20.7))
local gray             = hsv.new(hsv.h(0), hsv.s(0), hsv.v(34.5))
local green            = hsv.new(hsv.h(105), hsv.s(76.3), hsv.v(25.5))
local orange           = hsv.new(hsv.h(22), hsv.s(76.3), hsv.v(35.5))
local red              = hsv.new(hsv.h(7), hsv.s(76.3), hsv.v(30.5))
local white            = hsv.new(hsv.h(0), hsv.s(0), hsv.v(10))
local white_light      = hsv.new(hsv.h(0), hsv.s(0), hsv.v(13))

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
