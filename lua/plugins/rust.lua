-- Rust: LazyVim core does not start rust_analyzer on its own -- that comes with
-- the `lang.rust` extra (rustaceanvim). Enable the plain server so hover (K),
-- goto-def and completion work for .rs files.
--
-- Requires the binary, which is a rustup component (not a mason package):
--   rustup component add rust-analyzer
-- Docs in hover are read from local crate sources, so the dependency has to be
-- downloaded at least once: `cargo fetch` (or a build) after `cargo add`.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- mason = false: use the rustup-managed binary instead of a separate
        -- Mason download. LazyVim otherwise leaves enabling to mason-lspconfig,
        -- which only enables servers it installed itself -- hence no client.
        rust_analyzer = { mason = false },
      },
    },
  },
}
