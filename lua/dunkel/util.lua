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

return { copy = copy }
