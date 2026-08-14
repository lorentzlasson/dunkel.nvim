local hsv              = require('dunkel.hsv')

local background       = hsv.new(hsv.h(36), hsv.s(11.4), hsv.v(93.3), '#e4e4e4')
local background_dark  = hsv.new(hsv.h(36), hsv.s(11.4), hsv.v(89.8), '#dadada')
local background_light = hsv.new(hsv.h(36), hsv.s(11.4), hsv.v(96.5), '#eeeeee')
local contrast         = hsv.new(hsv.h(0), hsv.s(0), hsv.v(5.1), '#080808')
local contrast_light   = hsv.new(hsv.h(0), hsv.s(0), hsv.v(9), '#121212')
local foreground       = hsv.new(hsv.h(0), hsv.s(0), hsv.v(14.9), '#262626')
local gray             = hsv.new(hsv.h(0), hsv.s(0), hsv.v(34.9), '#585858')
local green            = hsv.new(hsv.h(114), hsv.s(100), hsv.v(30), '#005f00')
local orange           = hsv.new(hsv.h(25), hsv.s(100), hsv.v(78), '#d75f00')
local purple           = hsv.new(hsv.h(300), hsv.s(100), hsv.v(61.8), '#af00af')
local red              = hsv.new(hsv.h(7), hsv.s(100), hsv.v(61.8), '#af0000')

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
