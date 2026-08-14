local hsv              = require('dunkel.hsv')

local background       = hsv.new(hsv.h(0), hsv.s(0), hsv.v(9.4), '#1c1c1c')
local background_dark  = hsv.new(hsv.h(0), hsv.s(0), hsv.v(6.3), '#121212')
local background_light = hsv.new(hsv.h(0), hsv.s(0), hsv.v(12.5), '#262626')
local contrast         = hsv.new(hsv.h(46), hsv.s(5.5), hsv.v(92.5), '#e4e4e4')
local contrast_light   = hsv.new(hsv.h(0), hsv.s(0), hsv.v(93.3), '#eeeeee')
local foreground       = hsv.new(hsv.h(36), hsv.s(42.7), hsv.v(99.2), '#ffd787')
local gray             = hsv.new(hsv.h(0), hsv.s(0), hsv.v(67.1), '#a8a8a8')
local green            = hsv.new(hsv.h(94), hsv.s(41.1), hsv.v(82.0), '#afd787')
local orange           = hsv.new(hsv.h(25), hsv.s(60.7), hsv.v(94.9), '#ffaf5f')
local purple           = hsv.new(hsv.h(300), hsv.s(41.1), hsv.v(88.6), '#d787d7')
local red              = hsv.new(hsv.h(7), hsv.s(57.5), hsv.v(88.6), '#d75f5f')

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
  purple           = purple,
  red              = red,
}
