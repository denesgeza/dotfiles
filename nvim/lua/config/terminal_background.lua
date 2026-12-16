local M = {}

function M.apply()
  if vim.g.neovide or vim.g.vscode then
    return
  end

  for _, name in ipairs { 'Normal', 'NormalNC', 'EndOfBuffer', 'SignColumn', 'LineNr', 'CursorLineNr', 'FoldColumn' } do
    local highlight = vim.api.nvim_get_hl(0, { name = name, link = false })
    highlight.bg = 'NONE'
    vim.api.nvim_set_hl(0, name, highlight)
  end
end

return M
