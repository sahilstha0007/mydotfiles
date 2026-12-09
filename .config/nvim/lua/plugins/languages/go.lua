return {
  {
    'nvim-treesitter/nvim-treesitter',
    opts = { ensure_installed = { 'go', 'gomod', 'gowork', 'gosum' } },
  },
  -- neotest-golang is declared in plugins/test/core.lua, the single owner of
  -- neotest adapters; a second bare spec here registered it twice.
  {
    'leoluz/nvim-dap-go',
    ft = 'go',
    dependencies = { 'mfussenegger/nvim-dap' },
    config = function()
      require('dap-go').setup()
    end,
  },
  {
    -- Go DAP: launch config for the delve adapter (installed via mason-nvim-dap
    -- in plugins/dap/core.lua). `Space d c` on a Go file now just works.
    'mfussenegger/nvim-dap',
    optional = true,
    opts = function()
      local dap = require 'dap'
      dap.configurations.go = dap.configurations.go or {}
      table.insert(dap.configurations.go, {
        type = 'delve',
        request = 'launch',
        name = 'Debug (dlv)',
        program = '${file}',
        cwd = '${workspaceFolder}',
      })
    end,
  },
}
