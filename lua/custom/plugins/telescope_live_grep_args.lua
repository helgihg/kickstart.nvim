return {
  packs = { 'https://github.com/nvim-telescope/telescope-live-grep-args.nvim' },
  setup = function()
    require('telescope').load_extension 'live_grep_args'

    -- Overrides the builtin.live_grep mapping from init.lua (this file loads later).
    vim.keymap.set('n', '<leader>sg', function()
      local lga_actions = require 'telescope-live-grep-args.actions'
      local quote = lga_actions.quote_prompt()
      -- Telescope's default ripgrep arguments use --smart-case; swap it for --case-sensitive.
      -- Prompt flags come after these, so `-i` typed in the prompt still overrides it.
      local vimgrep_arguments = vim.tbl_map(
        function(arg) return arg == '--smart-case' and '--case-sensitive' or arg end,
        require('telescope.config').values.vimgrep_arguments
      )
      require('telescope').extensions.live_grep_args.live_grep_args {
        vimgrep_arguments = vimgrep_arguments,
        mappings = {
          i = { ['<C-k>'] = quote },
          n = { ['<C-k>'] = quote },
        },
      }
    end, { desc = '[S]earch by [G]rep (with args)' })
  end,
}
