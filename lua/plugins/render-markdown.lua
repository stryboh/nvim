-- Fix jumpy scrolling in big markdown files with tables.
-- Wide table rows + `wrap` (enabled for markdown by LazyVim's lazyvim_wrap_spell)
-- + anti-conceal (cursor line shown raw) => row height changes as the cursor
-- moves, so the view keeps jumping. Keep tables unwrapped and the cursor line
-- rendered; insert mode still shows raw markdown (render_modes default n/c/t).

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("user_markdown_nowrap", { clear = true }),
  pattern = { "markdown" },
  callback = function()
    vim.opt_local.wrap = false
    vim.opt_local.sidescrolloff = 8
    -- snacks.scroll's smooth-scroll animation fights render-markdown's virtual
    -- lines (table borders etc.), making the view bounce up and down.
    vim.b.snacks_scroll = false
  end,
})

return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = {
      anti_conceal = { enabled = false },
      win_options = {
        wrap = { default = false, rendered = false },
      },
    },
  },
}
