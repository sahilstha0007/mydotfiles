return {
  {
    'nvim-treesitter/nvim-treesitter',
    opts = { ensure_installed = { 'astro', 'css' } },
  },
  -- The astro formatter itself lives in plugins/formatting/conform.lua
  -- (single owner of formatters_by_ft); a second conform spec here was a
  -- duplicate declaration of the same plugin.
}
