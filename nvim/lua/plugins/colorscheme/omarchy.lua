return {
  -- Aether {{{
  {
    'omacom/aether.nvim',
    enabled = Enabled 'aether',
    branch = 'v3',
    priority = 1000,
    config = function(_, opts)
      require('aether').setup(opts)
    end,
  },
  -- }}}
  -- Ashen {{{
  {
    'ficcdaf/ashen.nvim',
    enabled = Enabled 'ashen',
    priority = 1000,
  },
  -- }}}
  -- Catppuccin {{{
  { 'catppuccin/nvim', name = 'catppuccin', enabled = Enabled 'catppuccin' },
  -- }}}
  -- Everforest (sainnhe) {{{
  {
    'sainnhe/everforest',
    enabled = Enabled 'everforest',
    name = 'everforest',
    priority = 1000,
    config = function()
      vim.g.everforest_current_word = 'underline' ---@type 'grey background' | 'underline' | 'high contrast background' | 'bold' | 'italic'
      vim.g.everforest_diagnostic_text_highlight = 0
      vim.g.everforest_float_style = 'dim' ---@type 'bright' | 'dim'
      vim.g.everforest_ui_contrast = 'high' ---@type 'low' | 'high'
      vim.g.everforest_dim_inactive_windows = 0
      vim.g.everforest_transparent_background = Settings.transparency and 2 or 0
      vim.g.everforest_cursor = 'auto' ---@type 'auto' | 'red' | 'green' | 'blue' | 'yellow' | 'purple' | 'orange'
      vim.g.everforest_disable_italic_comment = 0 ---@type 0 | 1
      vim.g.everforest_enable_italic = 1 ---@type 0 | 1
      vim.g.everforest_background = 'hard' ---@type 'soft' | 'medium' | 'hard'
      vim.g.everforest_better_performance = 1
    end,
  },
  -- }}}
  -- Everforest (Omarchy) {{{
  { 'neanias/everforest-nvim', enabled = Enabled 'everforest-omarchy' },
  -- }}}
  -- Flexoki {{{
  { 'kepano/flexoki-neovim', enabled = Enabled 'flexoki' },
  -- }}}
  -- Gruvbox {{{
  { 'ellisonleao/gruvbox.nvim', enabled = Enabled 'gruvbox' },
  -- }}}
  -- Hackerman {{{
  {
    'bjarneo/hackerman.nvim',
    enabled = Enabled 'hackerman',
    dependencies = { { 'bjarneo/aether.nvim', name = 'hackerman-aether' } },
  },
  -- }}}
  -- Kanagawa {{{
  {
    'rebelot/kanagawa.nvim',
    enabled = Enabled 'kanagawa',
    name = 'kanagawa',
    priority = 1000,
    opts = {
      transparent = Settings.transparency,
      functionStyle = { italic = true },
      typeStyle = { italic = true },
      dim_inactive = false,
      theme = 'wave', ---@type "wave" | "lotus" | "dragon"
      background = {
        dark = 'wave', ---@type "wave" | "dragon"
        light = 'lotus', ---@type "lotus"
      },
      colors = {
        theme = {
          all = {
            ui = {
              bg_gutter = 'none',
              float = { bg = 'none' },
            },
          },
          lotus = {
            ['@type.rust'] = { fg = '#a09cac' },
          },
        },
      },
      overrides = function(colors)
        local theme = colors.theme
        return {
          NormalFloat = { bg = 'none' },
          -- Pmenu = { bg = "#22252A", fg = "#C5CDD9" },
          -- PMenuSel = { bg = "#aaafff", fg = "#000000", italic = true, bold = true },
          Pmenu = { fg = theme.ui.shade0, bg = theme.ui.bg_p1, blend = 10 }, -- add `blend = vim.o.pumblend` to enable transparency
          -- PmenuSel = { fg = "NONE", bg = theme.ui.bg_p2 },
          FloatBorder = { bg = 'none' },
          FloatTitle = { bg = 'none' },
          FloatShadow = { bg = 'none' },
          FloatShadowThrough = { bg = 'none' },
          DjangoVarBlock = { fg = '#7FB4CA' },
          DjangoTagBlock = { fg = '#7FB4CA' },
          ['@keyword.operator'] = { fg = theme.syn.operator, italic = true },
          ['@string.documentation.python'] = { link = 'Comment' },
          ['@tag.attribute'] = { italic = true },
          NormalDark = { fg = theme.ui.fg_dim, bg = theme.ui.bg_m3 },
          LazyNormal = { bg = theme.ui.bg_m3, fg = theme.ui.fg_dim },
          MasonNormal = { bg = theme.ui.bg_m3, fg = theme.ui.fg_dim },
          StatusLineNC = { bg = theme.ui.bg_p1, blend = 10 },
          StatusLine = { bg = 'none' },
          WinSeparator = { link = 'Comment' },
          DiagnosticWarn = { italic = true },
          DiagnosticHint = { italic = true },
          DiagnosticError = { italic = true },
          DiagnosticInfo = { italic = true },
        }
      end,
    },
  },
  -- }}}
  -- Lumon {{{
  { 'omacom-io/lumon.nvim', enabled = Enabled 'lumon' },
  -- }}}
  -- Matte Black {{{
  { 'tahayvr/matteblack.nvim', enabled = Enabled 'matteblack' },
  -- }}}
  -- Nord {{{
  { 'EdenEast/nightfox.nvim', enabled = Enabled 'nightfox' },
  -- }}}
  -- Retro 82 {{{
  {
    'OldJobobo/retro-82.nvim',
    enabled = Enabled 'retro',
    priority = 1000,
  },
  -- }}}
  -- Rose Pine {{{
  {
    'rose-pine/neovim',
    enabled = Enabled 'rose-pine',
    name = 'rose-pine',
    config = function()
      vim.cmd 'colorscheme rose-pine'
    end,
  },
  -- }}}
  -- Tokyo Night {{{
  {
    'folke/tokyonight.nvim',
    enabled = Enabled 'tokyonight',
    priority = 1000,
    opts = {},
  },
  -- }}}
}

-- vim: set foldmethod=marker foldlevel=0 foldenable:
