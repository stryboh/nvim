-- Show every directory passed on Neovim's command line as a top-level tree.
--
-- Example: `nvim ~/work/api ~/work/web` shows only api and web in the
-- explorer. `<leader>e` restores that view; `<leader>E` switches to the
-- ordinary one-root view of the current working directory.
local function command_line_dirs()
  local dirs, seen = {}, {}

  for _, arg in ipairs(vim.fn.argv()) do
    local path = vim.fs.normalize(vim.fn.fnamemodify(arg, ":p"))
    if vim.fn.isdirectory(path) == 1 and not seen[path] then
      seen[path] = true
      dirs[#dirs + 1] = path
    end
  end

  return dirs
end

local launch_dirs = command_line_dirs()
local has_multiple_launch_dirs = #launch_dirs > 1

return {
  {
    "folke/snacks.nvim",
    opts = function(_, opts)
      opts.picker = opts.picker or {}
      opts.picker.sources = opts.picker.sources or {}

      -- Snacks' explorer has one Tree internally. Feed its normal explorer
      -- finder each requested root so the picker renders them as siblings.
      -- `dirs` is intentionally per-picker: <leader>E can still use one CWD.
      opts.picker.sources.explorer = vim.tbl_deep_extend("force", opts.picker.sources.explorer or {}, {
        dirs = has_multiple_launch_dirs and launch_dirs or nil,
        finder = function(explorer_opts, ctx)
          local find = require("snacks.picker.source.explorer").explorer(explorer_opts, ctx)
          local dirs = explorer_opts.dirs

          if not dirs or #dirs < 2 then
            return find
          end

          return function(cb)
            for _, dir in ipairs(dirs) do
              if vim.fn.isdirectory(dir) == 1 then
                ctx.picker:set_cwd(dir)
                find(cb)
              end
            end
          end
        end,
      })

      return opts
    end,
    keys = {
      {
        "<leader>fe",
        function()
          Snacks.explorer({
            cwd = has_multiple_launch_dirs and launch_dirs[#launch_dirs] or LazyVim.root(),
            dirs = has_multiple_launch_dirs and launch_dirs or nil,
          })
        end,
        desc = "Explorer (launch directories)",
      },
      { "<leader>e", "<leader>fe", desc = "Explorer (launch directories)", remap = true },
      {
        "<leader>fE",
        function()
          local cwd = vim.fn.getcwd()
          Snacks.explorer({ cwd = cwd, dirs = { cwd } })
        end,
        desc = "Explorer (cwd only)",
      },
      { "<leader>E", "<leader>fE", desc = "Explorer (cwd only)", remap = true },
    },
  },
}
