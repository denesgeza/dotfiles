local M = {}

local function omarchy_background()
  local path = vim.fn.expand '~/.local/state/omarchy/current/theme/colors.toml'
  local file, err = io.open(path, 'r')
  if not file then
    vim.notify(('Cannot read Omarchy theme colors at %s: %s'):format(path, err), vim.log.levels.ERROR)
    return
  end

  local background
  for line in file:lines() do
    background = line:match [=[^%s*background%s*=%s*["'](#[%x]+)["']]=]
    if background then
      break
    end
  end
  file:close()

  if not background or #background ~= 7 then
    vim.notify(('No valid background color in %s'):format(path), vim.log.levels.ERROR)
    return
  end
  return background
end

function M.apply()
  if vim.g.vscode then
    return
  end

  local background = 'NONE'
  if vim.g.neovide then
    background = omarchy_background()
    if not background then
      return
    end
  end

  for _, name in ipairs { 'Normal', 'NormalNC', 'EndOfBuffer', 'SignColumn', 'LineNr', 'CursorLineNr', 'FoldColumn' } do
    local highlight = vim.api.nvim_get_hl(0, { name = name, link = false })
    highlight.bg = background
    vim.api.nvim_set_hl(0, name, highlight)
  end
end

return M
