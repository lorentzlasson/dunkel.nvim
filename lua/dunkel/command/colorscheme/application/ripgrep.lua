local ripgrep = require('dunkel.util.ripgrep')

local generate = function(theme)
  for _, value in pairs(ripgrep.clear_all()) do
    print(value)
  end

  for _, value in pairs(ripgrep.line(theme.rgb)) do
    print(value)
  end

  for _, value in pairs(ripgrep.match(theme.rgb)) do
    print(value)
  end

  for _, value in pairs(ripgrep.path(theme.rgb)) do
    print(value)
  end

  print("\n")
end

return { generate = generate }
