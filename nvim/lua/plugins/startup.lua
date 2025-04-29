-- return {
--   'nvimdev/dashboard-nvim',
--   event = 'VimEnter',
--   config = function()
--     require('dashboard').setup {
--       theme = 'doom',
--       center = {
--         {
--           icon = '',
--           icon_hl = 'group',
--           desc = 'description',
--           desc_hl = 'group',
--           key = 'shortcut key in dashboard buffer not keymap !!',
--           key_hl = 'group',
--           key_format = ' [%s]',   -- `%s` will be substituted with value of `key`
--           action = '',
--         },
--       },
--       footer = {},
--     }
--   end,
--   dependencies = { { 'nvim-tree/nvim-web-devicons' } }
-- }

return {
  'goolord/alpha-nvim',
  config = function()
    local theme = require('alpha.themes.theta')
    theme.header.val = {
      -- [[   ___   __ _        __        ___ ___   ___ ]],
      -- [[  / _ ) / /(_)___   / /__ ____<  /( _ ) |_  |]],
      -- [[ / _  |/ // // _ \ /  '_//___// // _  |/ __/ ]],
      -- [[/____//_//_//_//_//_/\_\     /_/ \___//____/ ]],
      [[█▀▀▀▄ █     ▀▀█▀▀ █▄  █ █  ▄▀       █▀▀▀█  ▄█   ▄▀▀█▄    ▄▀ █▀▀▀▀]],
      [[█▀▀▀▄ █       █   █ ▀▄█ █▀▀▄        ▀▀▀▀█   █   █▄▀ █  ▄▀   ▀▀▀▀█]],
      [[▀▀▀▀  ▀▀▀▀▀ ▀▀▀▀▀ ▀   ▀ ▀   ▀       ▀▀▀▀▀ ▀▀▀▀▀  ▀▀▀  ▀     ▀▀▀▀▀]]
    }
    require 'alpha'.setup(theme.config)
  end
}
