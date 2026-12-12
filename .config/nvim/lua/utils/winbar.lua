-- Winbar: file path plus a treesitter symbol breadcrumb for the cursor.
-- Plugin-free on purpose: install.sh is the only place allowed to fetch
-- plugins, and the treesitter parsers are already loaded here. Renders
-- nothing for floats and special buffers so pickers, oil, lazygit and
-- terminals keep their own chrome.
local M = {}

local MAX_PARTS = 4

function M.render()
  if vim.bo.buftype ~= '' then
    return ''
  end
  if vim.api.nvim_win_get_config(0).relative ~= '' then
    return ''
  end
  local path = vim.fn.expand '%:.'
  if path == '' then
    return ''
  end

  local parts = {}
  local ok, node = pcall(vim.treesitter.get_node)
  if ok and node then
    while node and #parts < MAX_PARTS do
      local name = node:field('name')[1]
      if name then
        local text = vim.treesitter.get_node_text(name, 0)
        if text and #text <= 40 then
          table.insert(parts, 1, text)
        end
      end
      node = node:parent()
    end
  end

  local bar = '%#Directory# ' .. path .. ' '
  if #parts > 0 then
    bar = bar .. '%#Comment# › ' .. table.concat(parts, ' › ')
  end
  return bar .. '%='
end

return M
