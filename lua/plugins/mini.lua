return {
  {
    "echasnovski/mini.diff",
    config = function()
      require('mini.diff').setup({
        view = {
          style = 'sign',
          signs = { add = '▎', change = '▎', delete = '▎' },
        },
      })
      vim.keymap.set('v', 'go', function() require('mini.diff').toggle_overlay() end, { desc = 'Toggle diff overlay' })
    end,
  },
  {
    "echasnovski/mini.cursorword",
    config = function()
      require("mini.cursorword").setup()
    end,
  },
  {
    "echasnovski/mini.map",
    config = function()
      local minimap = require("mini.map")
      minimap.setup({
        integrations = {
          minimap.gen_integration.builtin_search(),
          minimap.gen_integration.gitsigns(),
          minimap.gen_integration.diagnostic(),
        },
        symbols = {
          encode = minimap.gen_encode_symbols.dot('4x2'),
        },
        window = {
          width = 15,
          winblend = 0,
        },
      })
      
      -- Remove background color
      vim.api.nvim_create_autocmd("VimEnter", {
        callback = function()
          vim.api.nvim_set_hl(0, "MiniMapNormal", { bg = "NONE" })
        end,
      })
      
      -- Open minimap by default
      vim.api.nvim_create_autocmd("BufEnter", {
        callback = function()
          if vim.bo.filetype ~= "NvimTree" then
            minimap.open()
          end
        end,
      })
    end,
  },
}
