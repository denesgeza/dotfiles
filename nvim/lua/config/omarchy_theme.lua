local path = vim.fn.expand('~/.local/state/omarchy/current/theme/neovim.lua')
local ok, specs = pcall(dofile, path)
if not ok then
  error(('Could not load Omarchy Neovim theme config at %s: %s'):format(path, specs))
end

if type(specs) ~= 'table' then
  error(('Invalid Omarchy Neovim theme config at %s'):format(path))
end

local plugins = {}
local colorscheme
local background

for _, spec in ipairs(specs) do
  if type(spec) == 'table' and spec[1] == 'LazyVim/LazyVim' then
    local opts = spec.opts
    if type(opts) == 'table' then
      colorscheme = opts.colorscheme or colorscheme
      background = opts.background or background
    end
  else
    if type(spec) == 'table' then
      spec.lazy = false
    end
    plugins[#plugins + 1] = spec
  end
end

if type(colorscheme) ~= 'string' then
  error(('No colorscheme found in Omarchy Neovim theme config at %s'):format(path))
end

if colorscheme == 'everforest' and type(background) == 'string' then
  vim.g.everforest_background = background
end

return {
  background = background,
  colorscheme = colorscheme,
  plugins = plugins,
}
