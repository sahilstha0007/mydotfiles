-- Completion via blink.cmp — a single fast (Rust core) plugin that replaces
-- nvim-cmp + its source plugins + LuaSnip. `version = '*'` pulls a prebuilt
-- binary, so no local Rust toolchain is required.
return {
  {
    'saghen/blink.cmp',
    event = 'InsertEnter',
    version = '*',
    dependencies = {
      'folke/lazydev.nvim',
      'rafamadriz/friendly-snippets', -- loaded by blink's native vim.snippet engine
    },
    ---@module 'blink.cmp'
    ---@type blink.cmp.Config
    opts = {
      -- Default preset: <C-y> accept, <C-n>/<C-p> select, <C-space> open/docs,
      -- <C-e> hide, <C-b>/<C-f> scroll docs, <Tab>/<S-Tab> snippet jump.
      keymap = {
        preset = 'default',
        -- Space closes the completion menu instead of re-filtering with it
        -- open — the re-filter caused flicker / cursor jumps / "no matches"
        -- flashing while typing code. This hides the menu AND inserts the
        -- space. Two gotchas, learned the hard way:
        --   * must return the literal ' ' character — expr-mapping results are
        --     NOT termcode-expanded, so '<Space>' would type "<Space>" text
        --   * a plain { 'hide', 'fallback' } would EAT the space whenever the
        --     menu is open, because hide() returns true when it hid something
        ['<space>'] = {
          function()
            require('blink.cmp').hide()
            return ' '
          end,
        },
      },
      appearance = { nerd_font_variant = 'mono' },
      completion = {
        list = {
          selection = { preselect = true, auto_insert = false },
        },
        -- Frosted menu + docs: blink draws its own windows, so the global
        -- 'pumblend' option doesn't apply; match the float winblend set in
        -- options.lua instead of hardcoding a second value.
        menu = { winblend = vim.o.winblend },
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 200,
          window = { winblend = vim.o.winblend },
        },
      },
      -- Signature help: disabled in blink.cmp because its experimental auto-signature
      -- triggers on `(` / `,` and lingers over code while typing. Native LSP
      -- signature help is wired to <C-k> in insert mode and <leader>ck in normal mode
      -- (lspconfig.lua), which dismisses cleanly on any cursor movement.
      signature = {
        enabled = false,
      },
      sources = {
        default = { 'lsp', 'path', 'snippets', 'lazydev' },
        providers = {
          -- lazydev completions for editing this Neovim config; high score so
          -- they outrank (and dedupe) lua_ls's own suggestions.
          lazydev = {
            name = 'LazyDev',
            module = 'lazydev.integrations.blink',
            score_offset = 100,
          },
        },
      },
      -- Use blink's built-in snippet engine (no LuaSnip).
      snippets = { preset = 'default' },
      fuzzy = { implementation = 'prefer_rust_with_warning' },
    },
  },
}
-- vim: ts=2 sts=2 sw=2 et
