-- Automatically adjust leadmultispace based on the active shiftwidth
function AdjustLeadMultispace()

  local sw = vim.bo.shiftwidth
  local nwidth = sw-1;

  local format
  local limit = nwidth == 1 and 10 or 100;

  format = string.format('%%%dd>', nwidth)

  -- Use a nice vertical line, then fill the rest with spaces
  local lead = ""

  for i = 1, limit do
    local val = i % limit
    lead = lead .. string.format(format, val)
  end

  vim.opt_local.listchars:append({ leadmultispace = lead })

end

--[[
vim.api.nvim_create_autocmd("OptionSet", {
  pattern = "shiftwidth,tabstop",
  callback = AdjustLeadMultispace,
})
]]--

vim.api.nvim_create_autocmd({ "BufReadPost"}, {
  pattern = "*",
  callback = AdjustLeadMultispace,
})
