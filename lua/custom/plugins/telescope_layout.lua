return {
  setup = function()
    -- set_defaults (not telescope.setup) so extension config is left untouched.
    require('telescope.config').set_defaults {
      -- Stack results above the preview instead of side by side.
      layout_strategy = 'vertical',
      layout_config = { vertical = { preview_height = 0.5, mirror = false } },
    }
  end,
}
