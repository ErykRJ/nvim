return {
  {
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup()
    end,
  },
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim", "neovim/nvim-lspconfig", "hrsh7th/cmp-nvim-lsp" },
    config = function()
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- Configure diagnostics to hide signs and inline messages
      vim.diagnostic.config({
        signs = false,  -- Hide the letters/symbols in sign column
        virtual_text = false,  -- Hide inline error messages
        underline = true,
        update_in_insert = false,
      })

      vim.api.nvim_create_autocmd("CursorMoved", {
        callback = function()
          vim.diagnostic.open_float(nil, { focusable = false })
        end,
      })
      
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(args)
          local opts = { buffer = args.buf }
          vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
          vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
        end,
      })
      
      require("mason-lspconfig").setup({
        ensure_installed = {
          "jdtls",
          "lua_ls",
          "ts_ls",
          "kotlin_language_server",
          "marksman",
          "ty",
        },
        automatic_installation = true,
        handlers = {
          function(server_name)
            require("lspconfig")[server_name].setup({ capabilities = capabilities })
          end,
          ty = function()
            require("lspconfig").ty.setup({
              cmd = { "ty", "lsp" },
              settings = {
                ty = {
                  environment = {
                    python = vim.fn.exepath("python3") or vim.fn.exepath("python")
                  }
                }
              },
              capabilities = capabilities,
              root_dir = require("lspconfig").util.root_pattern("pyproject.toml", "ty.toml", ".git"),
            })
          end,
        },
      })
    end,
  },
  {
    "neovim/nvim-lspconfig",
  },
}
