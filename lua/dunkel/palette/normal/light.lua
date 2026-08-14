local hsv              = require('dunkel.hsv')

local background       = hsv.new(hsv.h(36), hsv.s(28.3), hsv.v(87.5), '#ffd7af')
local background_dark  = hsv.new(hsv.h(36), hsv.s(28.3), hsv.v(84.5), '#d7af87')
local background_light = hsv.new(hsv.h(36), hsv.s(28.3), hsv.v(90.5), '#ffdfaf')
local contrast         = hsv.new(hsv.h(0), hsv.s(0), hsv.v(24.7), '#3a3a3a')
local contrast_light   = hsv.new(hsv.h(0), hsv.s(0), hsv.v(27.7), '#444444')
local foreground       = hsv.new(hsv.h(0), hsv.s(0), hsv.v(29.1), '#4e4e4e')
local gray             = hsv.new(hsv.h(0), hsv.s(0), hsv.v(47.8), '#7a7a7a')
local green            = hsv.new(hsv.h(114), hsv.s(41.5), hsv.v(41.6), '#005f00')
local orange           = hsv.new(hsv.h(25), hsv.s(80.6), hsv.v(78.8), '#d75f00')
local purple           = hsv.new(hsv.h(300), hsv.s(45), hsv.v(62.7), '#af5faf')
local red              = hsv.new(hsv.h(7), hsv.s(58.1), hsv.v(62.7), '#af5f5f')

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
