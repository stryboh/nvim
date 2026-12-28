-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Global border for native floats (LSP hover/signature help, diagnostics, etc).
-- Colored by FloatBorder, which the pulsar theme sets to magenta.
vim.o.winborder = "rounded"
vim.filetype.add({ extension = { tf = "terraform" } })
-- Terragrunt/Terraform plan text dumps -> syntax/tfplan.vim
vim.filetype.add({ pattern = { [".*plan.*%.txt"] = "tfplan", [".*%.tfplan%.txt"] = "tfplan" } })
-- Terraform templates: foo.js.tpl -> javascript, foo.sh.tftpl -> sh, user_data.tpl -> by shebang
local function inner_ft(path, bufnr)
  return (vim.filetype.match({ buf = bufnr, filename = (path:gsub("%.t[f]?t?pl$", "")) }))
end
vim.filetype.add({ pattern = { [".*%.tpl"] = inner_ft, [".*%.tftpl"] = inner_ft } })
