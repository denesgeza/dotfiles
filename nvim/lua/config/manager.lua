local term = require('config.functions').get_terminal_info().terminal

local Manager = {
  ---@type table<string, {enabled: boolean, defaults: boolean}>
  plugins = {
    -- Coding {{{
    ['blink'] = { enabled = Settings.completion == 'blink' },
    ['blink-copilot'] = { enabled = false },
    ['codecompanion'] = { enabled = false },
    ['copilot-chat'] = { enabled = false },
    ['conform'] = { enabled = true },
    ['trouble'] = { enabled = false },
    -- }}}
    -- Colorscheme {{{
    -- Generated themes: Anduril Bluechip, Ethereal, Jade Horse, Last Horizon,
    -- Lupine, Miasma, Ristretto, Starship, Vantablack, and White.
    ['aether'] = { enabled = true },
    ['ashen'] = { enabled = true }, -- Solitude
    ['catppuccin'] = { enabled = true }, -- Catppuccin and Catppuccin Latte
    ['everforest'] = { enabled = true }, -- sainnhe/everforest
    ['everforest-omarchy'] = { enabled = true }, -- neanias/everforest-nvim
    ['flexoki'] = { enabled = true },
    ['gruvbox'] = { enabled = true },
    ['hackerman'] = { enabled = true },
    ['kanagawa'] = { enabled = true },
    ['lumon'] = { enabled = true },
    ['matteblack'] = { enabled = true },
    ['nightfox'] = { enabled = true }, -- Nord
    ['retro'] = { enabled = true }, -- Retro 82
    ['rose-pine'] = { enabled = true },
    ['tokyonight'] = { enabled = true },
    -- }}}
    -- Editor {{{
    ['dadbod'] = { enabled = false },
    ['flash'] = { enabled = false },
    ['gitsigns'] = { enabled = true },
    ['nvim-surround'] = { enabled = Settings.surround == 'nvim-surround' },
    ['obsidian'] = { enabled = true },
    ['which-key'] = { enabled = true },
    -- }}}
    -- UI {{{
    ['bufferline'] = { enabled = Settings.tabline == true },
    ['render-markdown'] = { enabled = true },
    ['snacks'] = { enabled = true },
    ['todo-comments'] = { enabled = true },
    -- }}}
    -- Languages {{{
    ['python'] = { enabled = true },
    ['latex'] = { enabled = false },
    ['typescript'] = { enabled = true },
    ['typst'] = { enabled = true },
    -- }}}
    -- Python {{{
    ['uv'] = { enabled = true },
    ['django'] = { enabled = false },
    -- }}}
  },
}

return Manager
