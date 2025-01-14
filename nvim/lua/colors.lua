function SetThemeWT(color)
  vim.cmd("colorscheme " .. color)
  if vim.g.borderBGclean then
    -- vim.cmd('hi FloatBorder guibg=None')
    -- vim.cmd('hi Float guibg=None')
    vim.cmd('hi TelescopeBorder guibg=None')
  end
  if vim.g.noBG then
    vim.cmd('hi Normal guibg=None')
  end
end
