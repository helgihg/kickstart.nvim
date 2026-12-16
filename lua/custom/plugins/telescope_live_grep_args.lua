return {
  packs = { 'https://github.com/nvim-telescope/telescope-live-grep-args.nvim' },
  setup = function()
    require('telescope').load_extension 'live_grep_args'

    -- Overrides the builtin.live_grep mapping from init.lua (this file loads later).
    vim.keymap.set('n', '<leader>sg', function()
      local lga_actions = require 'telescope-live-grep-args.actions'
      local quote = lga_actions.quote_prompt()
      require('telescope').extensions.live_grep_args.live_grep_args {
        mappings = {
          i = { ['<C-k>'] = quote },
          n = { ['<C-k>'] = quote },
        },
      }
    end, { desc = '[S]earch by [G]rep (with args)' })
  end,
}
