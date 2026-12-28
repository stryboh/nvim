-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Terraform templates: ${...} / %{...} isn't valid in the inner language, so hide LSP/linter errors
local function disable_tpl_diagnostics(buf)
  if vim.api.nvim_buf_get_name(buf):match("%.tf?t?pl$") then
    vim.diagnostic.enable(false, { bufnr = buf })
  end
end
vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile", "BufFilePost" }, {
  group = vim.api.nvim_create_augroup("tf_template_diagnostics", { clear = true }),
  callback = function(ev)
    disable_tpl_diagnostics(ev.buf)
  end,
})
-- This file loads on VeryLazy when nvim is started with a file, so cover buffers that are already open
for _, buf in ipairs(vim.api.nvim_list_bufs()) do
  disable_tpl_diagnostics(buf)
end
