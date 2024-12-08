local function copy(t)
  if type(t) ~= "table" then return t end
  local meta = getmetatable(t)
  local target = {}
  for k, v in pairs(t) do
    if type(v) == "table" then
      target[k] = copy(v)
    else
      target[k] = v
    end
  end
  setmetatable(target, meta)
  return target
end

local function reload()
  package.loaded['dunkel.palette'] = nil
  package.loaded['dunkel.palette.normal'] = nil
  package.loaded['dunkel.palette.normal.dark'] = nil
  package.loaded['dunkel.palette.normal.light'] = nil
  package.loaded['dunkel.palette.kontrast'] = nil
  package.loaded['dunkel.palette.kontrast.dark'] = nil
  package.loaded['dunkel.palette.kontrast.light'] = nil

  palette = require('dunkel.palette')
end

return { copy = copy, reload = reload }
