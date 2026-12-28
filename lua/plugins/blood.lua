-- Blood language support: https://github.com/anomalyco/blood/tree/dev/editors/nvim
return {
  -- 1. filetype detection (.blood), indent, comments, + queries/blood/{highlights,folds}.scm
  -- NB: lazy.nvim has no `rtp` option (the README's snippet is a no-op), so add the subdir by hand.
  {
    "anomalyco/blood",
    lazy = false,
    config = function(plugin)
      local dir = plugin.dir .. "/editors/nvim"
      vim.opt.rtp:append(dir)
      dofile(dir .. "/ftdetect/blood.lua") -- ftdetect/ in a late rtp entry isn't auto-sourced
    end,
  },

  -- 2. Tree-sitter parser (nvim-treesitter `main` branch).
  -- LazyVim then starts highlighting + treesitter folds for `blood` buffers by itself.
  {
    "nvim-treesitter/nvim-treesitter",
    init = function()
      vim.api.nvim_create_autocmd("User", {
        pattern = "TSUpdate",
        callback = function()
          require("nvim-treesitter.parsers").blood = {
            install_info = { url = "https://github.com/anomalyco/tree-sitter-blood" },
          }
        end,
      })
    end,
    opts = { ensure_installed = { "blood" } },
  },

  -- 3. `blood lsp` (needs `blood` on PATH; not in mason)
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        blood = {
          mason = false,
          cmd = { "blood", "lsp" },
          filetypes = { "blood" },
          root_dir = function(bufnr, on_dir)
            local name = vim.api.nvim_buf_get_name(bufnr)
            local root = vim.fs.root(name, "workspace.blood")
              or vim.fs.root(name, "package.blood")
              or vim.fs.root(name, ".git")
            if root then
              on_dir(root)
            end
          end,
        },
      },
    },
  },
}
