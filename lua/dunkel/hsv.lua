local rgb = require('dunkel.rgb')
local copy = require('dunkel.util').copy

-- H

local H = {}
H.__index = H

local function h(value)
  if value < 0 then
    return nil
  end

  if value >= 360 then
    return nil
  end

  return setmetatable({ value = value }, H)
end

function H:adjust(value)
  local new_value = (self.value + value) % 360
  return setmetatable({ value = new_value }, H)
end

-- S

local S = {}
S.__index = S

local function s(value)
  if value < 0 then
    return nil
  end

  if value > 100 then
    return nil
  end

  return setmetatable({ value = value }, S)
end

function S:adjust(value)
  local new_value = self.value + value

  if new_value > 100 then
    new_value = 100
  end

  if new_value < 0 then
    new_value = 0
  end

  return setmetatable({ value = new_value }, S)
end

-- V

local V = {}
V.__index = V

local function v(value)
  if value < 0 then
    return nil
  end

  if value > 100 then
    return nil
  end

  return setmetatable({ value = value }, V)
end

function V:adjust(value)
  local new_value = self.value + value

  if new_value > 100 then
    new_value = 100
  end

  if new_value < 0 then
    new_value = 0
  end

  return setmetatable({ value = new_value }, V)
end

local Hsv = {}
Hsv.__index = Hsv

local function new(hue, saturation, value, fallback_256_color)
  if getmetatable(hue) ~= H then
    return nil
  end

  if getmetatable(saturation) ~= S then
    return nil
  end

  if getmetatable(value) ~= V then
    return nil
  end

  return setmetatable({
      h = hue,
      s = saturation,
      v = value,
      fallback_256_color = fallback_256_color
    },
    Hsv
  )
end

local function rgb_prime(h_value, c, x)
  if h_value < 60 then
    return c, x, 0
  end

  if h_value < 120 then
    return x, c, 0
  end

  if h_value < 180 then
    return 0, c, x
  end

  if h_value < 240 then
    return 0, x, c
  end

  if h_value < 300 then
    return x, 0, c
  end

  return c, 0, x
end

function Hsv:rgb()
  local h_value = self.h.value
  local s_value = self.s.value / 100
  local v_value = self.v.value / 100

  local c = v_value * s_value
  local x = c * (1 - math.abs(((h_value / 60) % 2) - 1))
  local m = v_value - c

  local r_prime, g_prime, b_prime = rgb_prime(h_value, c, x)

  local r = rgb.r((r_prime + m) * 255)
  local g = rgb.g((g_prime + m) * 255)
  local b = rgb.b((b_prime + m) * 255)

  return rgb.new(r, g, b)
end

function Hsv:adjust_h(value)
  local new_h = self.h:adjust(value)

  local adjusted = copy(self)
  adjusted.h = new_h
  return adjusted
end

function Hsv:adjust_s(value)
  local new_s = self.s:adjust(value)

  local adjusted = copy(self)
  adjusted.s = new_s
  return adjusted
end

function Hsv:adjust_v(value)
  local new_v = self.v:adjust(value)

  local adjusted = copy(self)
  adjusted.v = new_v
  return adjusted
end

return {
  H = H,
  Hsv = Hsv,
  S = S,
  V = V,
  h = h,
  new = new,
  s = s,
  v = v,
}
