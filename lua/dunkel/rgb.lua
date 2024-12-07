local function to_value(value)
  if value < 0 then
    return nil
  end

  if value > 255 then
    return nil
  end

  return math.floor(value + 0.5)
end

-- R

local R = {}
R.__index = R

local function r(value)
  value = to_value(value)
  if value == nil then
    return nil
  end

  return setmetatable({ value = value }, R)
end

-- G

local G = {}
G.__index = G

local function g(value)
  value = to_value(value)
  if value == nil then
    return nil
  end

  return setmetatable({ value = value }, G)
end

-- B

local B = {}
B.__index = B

local function b(value)
  value = to_value(value)
  if value == nil then
    return nil
  end

  return setmetatable({ value = value }, B)
end

-- Rgb

local Rgb = {}
Rgb.__index = Rgb

local function new(red, green, blue)
  if getmetatable(red) ~= R then
    return nil
  end

  if getmetatable(green) ~= G then
    return nil
  end

  if getmetatable(blue) ~= B then
    return nil
  end

  return setmetatable({ r = red, g = green, b = blue }, Rgb)
end

function Rgb:hex()
  return
      '#' ..
      ('%02X'):format(self.r.value) ..
      ('%02X'):format(self.g.value) ..
      ('%02X'):format(self.b.value)
end

return {
  r = r,
  g = g,
  b = b,
  new = new,
}
