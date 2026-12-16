vim.g.mapleader = ' '
vim.g.maplocalleader = ','

local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = 'https://github.com/folke/lazy.nvim.git'
  local out = vim.fn.system { 'git', 'clone', '--filter=blob:none', '--branch=stable', lazyrepo, lazypath }
  if vim.v.shell_error ~= 0 then
    error('Error cloning lazy.nvim:\n' .. out)
  end
end

---@type vim.Option
local rtp = vim.opt.rtp
rtp:prepend(lazypath)

local omarchy_theme = require 'config.omarchy_theme'
local plugins = {
  { import = 'plugins.code' },
  { import = 'plugins.colorscheme' },
  { import = 'plugins.lang' },
  { import = 'plugins.ui' },
}
local theme_plugins = {
  ['omacom/aether.nvim'] = 'aether',
  ['ficcdaf/ashen.nvim'] = 'ashen',
  ['catppuccin/nvim'] = 'catppuccin',
  ['neanias/everforest-nvim'] = 'everforest-omarchy',
  ['kepano/flexoki-neovim'] = 'flexoki',
  ['ellisonleao/gruvbox.nvim'] = 'gruvbox',
  ['bjarneo/hackerman.nvim'] = 'hackerman',
  ['rebelot/kanagawa.nvim'] = 'kanagawa',
  ['omacom-io/lumon.nvim'] = 'lumon',
  ['tahayvr/matteblack.nvim'] = 'matteblack',
  ['EdenEast/nightfox.nvim'] = 'nightfox',
  ['OldJobobo/retro-82.nvim'] = 'retro',
  ['rose-pine/neovim'] = 'rose-pine',
  ['folke/tokyonight.nvim'] = 'tokyonight',
}

for _, spec in ipairs(omarchy_theme.plugins) do
  local key = theme_plugins[spec[1]]
  if key and not Enabled(key) then
    Settings.colorscheme = 'default'
    vim.notify(('Omarchy theme plugin %s is disabled; using default colorscheme'):format(key), vim.log.levels.WARN)
  else
    if spec[1] == 'omacom/aether.nvim' then
      spec.name = 'aether.nvim'
    elseif spec[1] == 'bjarneo/hackerman.nvim' then
      spec.dependencies = { { 'bjarneo/aether.nvim', name = 'hackerman-aether' } }
    end
    plugins[#plugins + 1] = spec
  end
end

require('lazy').setup {
  spec = plugins,
  defaults = {
    lazy = true, ---@type boolean
    version = false, ---@type false | "*"
  },
  dev = {
    path = '~/Projects/',
    patterns = {},
    fallback = false,
  },
  install = {
    missing = true,
    colorscheme = { Settings.colorscheme },
  },
  checker = { enabled = true, notify = true, frequency = 3600 },
  ui = {
    -- a number <1 is a percentage., >1 is a fixed size
    size = { width = 0.8, height = 0.8 },
    wrap = true, -- wrap the lines in the ui
    -- The border to use for the UI window. Accepts same border values as |nvim_open_win()|.
    border = 'single',
    -- The backdrop opacity. 0 is fully opaque, 100 is fully transparent.
    backdrop = 80,
    title = 'PLUGIN MANAGER', ---@type string only works when border is not "none"
    title_pos = 'center', ---@type "center" | "left" | "right"
    -- Show pills on top of the Lazy window
    pills = true, ---@type boolean
    icons = {
      cmd = '⌘',
      config = '🛠',
      event = '📅',
      ft = '📂',
      init = '⚙',
      keys = '🗝',
      plugin = '🔌',
      runtime = '💻',
      require = '🌙',
      source = '📄',
      start = '🚀',
      task = '📌',
      lazy = '💤 ',
    },
  },
  rocks = { hererocks = true, enabled = false },
}
