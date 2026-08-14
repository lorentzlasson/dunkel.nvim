local hsv              = require('dunkel.hsv')

local background       = hsv.new(hsv.h(0), hsv.s(0), hsv.v(15.7), '#262626')
local background_dark  = hsv.new(hsv.h(0), hsv.s(0), hsv.v(12.5), '#1c1c1c')
local background_light = hsv.new(hsv.h(0), hsv.s(0), hsv.v(18.8), '#303030')
local contrast         = hsv.new(hsv.h(44), hsv.s(10), hsv.v(85.9), '#d7d7d7')
local contrast_light   = hsv.new(hsv.h(44), hsv.s(9.7), hsv.v(88.6), '#dadada')
local foreground       = hsv.new(hsv.h(36), hsv.s(28.3), hsv.v(87.5), '#ffd7af')
local gray             = hsv.new(hsv.h(0), hsv.s(0), hsv.v(56.5), '#949494')
local green            = hsv.new(hsv.h(94), hsv.s(19.1), hsv.v(76.1), '#afd7af')
local orange           = hsv.new(hsv.h(25), hsv.s(37.8), hsv.v(85.1), '#d7af87')
local purple           = hsv.new(hsv.h(300), hsv.s(25), hsv.v(85.1), '#d7afd7')
local red              = hsv.new(hsv.h(7), hsv.s(36.3), hsv.v(87.5), '#d78787')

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
