local hsv              = require('dunkel.hsv')

local background       = hsv.new(hsv.h(36), hsv.s(11.4), hsv.v(93.3))
local background_dark  = hsv.new(hsv.h(36), hsv.s(11.4), hsv.v(89.8))
local background_light = hsv.new(hsv.h(36), hsv.s(11.4), hsv.v(96.5))
local foreground       = hsv.new(hsv.h(0), hsv.s(0), hsv.v(14.9))
local gray             = hsv.new(hsv.h(0), hsv.s(0), hsv.v(34.9))
local green            = hsv.new(hsv.h(114), hsv.s(100), hsv.v(30))
local orange           = hsv.new(hsv.h(22), hsv.s(100), hsv.v(78))
local red              = hsv.new(hsv.h(7), hsv.s(100), hsv.v(61.8))
local white            = hsv.new(hsv.h(0), hsv.s(100), hsv.v(5.1))
local white_light      = hsv.new(hsv.h(0), hsv.s(100), hsv.v(7.8))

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
