local parse_option = function(option)
  for key, value in option:gmatch('([%w-]+)=([%w-]+)') do
    return { key = key, value = value }
  end
  return nil
end

local parse_options = function(default_options, ...)
  local options = {}

  for _, option in ipairs({ ... }) do
    local parsed = parse_option(option)
    if parsed ~= nil then
      options[parsed.key] = parsed.value
    end
  end

  return vim.tbl_deep_extend('force', default_options, options)
end
