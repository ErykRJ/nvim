-- Image viewing support for Neovim (iTerm2 + SSH + tmux)
-- To remove: delete this file and run :Lazy clean in Neovim

return {
  "3rd/image.nvim",
  build = false,
  opts = {
    backend = "kitty",
    integrations = {
      markdown = {
        enabled = true,
        clear_in_insert_mode = true,
        download_remote_images = false,
        only_render_image_at_cursor = false,
      },
    },
    max_width = 80,
    max_height = 30,
    window_overlap_clear_enabled = false,
    tmux_show_only_in_active_window = true,
  },
  config = function(_, opts)
    require("image").setup(opts)

    vim.api.nvim_create_autocmd("BufReadCmd", {
      pattern = { "*.png", "*.jpg", "*.jpeg", "*.gif", "*.webp" },
      callback = function(ev)
        vim.bo[ev.buf].buftype = "nofile"
        vim.wo.number = false
        vim.wo.relativenumber = false
        vim.wo.signcolumn = "no"
        local img = require("image").from_file(ev.file, {
          window = vim.api.nvim_get_current_win(),
          buffer = ev.buf,
          with_virtual_padding = true,
        })
        if img then
          vim.defer_fn(function()
            img:render()
          end, 50)
        end
      end,
    })
  end,
}
