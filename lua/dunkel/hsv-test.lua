---@diagnostic disable: need-check-nil

local inspect = require('inspect')
local luaunit = require('luaunit')
local hsv = require('dunkel.hsv')
local rgb = require('dunkel.rgb')

local TestHsv = {}

-- h

function TestHsv:testValueBelow0_h_expectNil()
  -- Act + Assert
  luaunit.assertEquals(nil, hsv.h(-1))
end

function TestHsv:testValueAt360_h_expectNil()
  -- Act + Assert
  luaunit.assertEquals(nil, hsv.h(360))
end

function TestHsv:testValueInRange_h_expectH()
  -- Act
  local actual = hsv.h(105.3)

  -- Assert
  luaunit.assertEquals(105.3, actual.value)
  luaunit.assertEquals(hsv.H, getmetatable(actual))
end

-- s

function TestHsv:testValueBelow0_s_expectNil()
  -- Act + Assert
  luaunit.assertEquals(nil, hsv.s(-1))
end

function TestHsv:testValueAbove100_s_expectNil()
  -- Act + Assert
  luaunit.assertEquals(nil, hsv.s(101))
end

function TestHsv:testValueInRange_s_expectS()
  -- Act
  local actual = hsv.s(95.2)

  -- Assert
  luaunit.assertEquals(95.2, actual.value)
  luaunit.assertEquals(hsv.S, getmetatable(actual))
end

-- v

function TestHsv:testValueBelow0_v_expectNil()
  -- Act + Assert
  luaunit.assertEquals(nil, hsv.v(-1))
end

function TestHsv:testValueAbove100_v_expectNil()
  -- Act + Assert
  luaunit.assertEquals(nil, hsv.v(101))
end

function TestHsv:testValueInRange_v_expectV()
  -- Act
  local actual = hsv.v(80.3)

  -- Assert
  luaunit.assertEquals(80.3, actual.value)
  luaunit.assertEquals(hsv.V, getmetatable(actual))
end

-- Vadjust

function TestHsv:testAdjustBelowRange_Vadjust_expectMinValue()
  -- Act
  local actual = hsv.v(10):adjust(-15)

  -- Assert
  luaunit.assertEquals(0, actual.value)
end

function TestHsv:testAdjusAboveRange_Vadjust_expectMaxValue()
  -- Act
  local actual = hsv.v(10):adjust(95)

  -- Assert
  luaunit.assertEquals(100, actual.value)
end

function TestHsv:testAdjusInRange_Vadjust_expectMaxValue()
  -- Act
  local actual = hsv.v(10):adjust(20)

  -- Assert
  luaunit.assertEquals(30, actual.value)
end

-- new

function TestHsv:testInvalidH_new_expectNil()
  -- Act + Assert
  luaunit.assertEquals(nil, hsv.new(nil, hsv.s(50), hsv.v(50)))
end

function TestHsv:testInvalidS_new_expectNil()
  -- Act + Assert
  luaunit.assertEquals(nil, hsv.new(hsv.h(50), nil, hsv.v(50)))
end

function TestHsv:testInvalidV_new_expectNil()
  -- Act + Assert
  luaunit.assertEquals(nil, hsv.new(hsv.h(50), hsv.s(50), nil))
end

function TestHsv:testValidValues_new_expectHsv()
  -- Act
  local actual = hsv.new(hsv.h(50), hsv.s(51), hsv.v(52))

  -- Assert
  luaunit.assertEquals(hsv.h(50), actual.h)
  luaunit.assertEquals(hsv.s(51), actual.s)
  luaunit.assertEquals(hsv.v(52), actual.v)
  luaunit.assertEquals(hsv.Hsv, getmetatable(actual))
end

function TestHsv:testConvertHsv_rbg_expectRgb()
  -- Act
  local actual = hsv.new(hsv.h(100.4), hsv.s(57), hsv.v(49.3)):rgb()

  -- Assert
  luaunit.assertEquals(rgb.new(rgb.r(77), rgb.g(126), rgb.b(54)), actual)
end

return TestHsv
