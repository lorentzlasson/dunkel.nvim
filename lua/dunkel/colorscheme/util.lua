local hi = function(group, value)
  value.force = true
  value.cterm = value.cterm or {}

  vim.api.nvim_set_hl(0, group, value)
end

return { hi = hi }
