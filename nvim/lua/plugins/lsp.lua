return {
  {
    "williamboman/mason.nvim",
    build = ":MasonUpdate",
    config = function()
      require("mason").setup()
    end,
  },

  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "mason.nvim" },
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = {
          "pyright",
          "yamlls",
          "lemminx",
          "taplo",
          "marksman",
          "ts_ls",
          "jsonls",
          "html",
          "gopls",
          "jdtls",
          "angularls",
          "bashls",
          "clangd",
          "cmake",
          "lua_ls",
        },
      })
    end,
  },

  {
    "neovim/nvim-lspconfig",
    config = function()
      -- Lua
      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            diagnostics = {
              globals = { "vim" },
            },
          },
        },
      })

      -- Enable all servers
      local servers = {
        "pyright",
        "yamlls",
        "lemminx",
        "taplo",
        "marksman",
        "ts_ls",
        "jsonls",
        "html",
        "gopls",
        "jdtls",
        "angularls",
        "bashls",
        "clangd",
        "cmake",
        "lua_ls",
      }

      for _, server in ipairs(servers) do
        vim.lsp.enable(server)
      end

      -- Keymaps
      vim.keymap.set("n", "gd", vim.lsp.buf.definition)
      vim.keymap.set("n", "gr", vim.lsp.buf.references)
      vim.keymap.set("n", "K", vim.lsp.buf.hover)
      vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename)
      vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action)
      vim.keymap.set("n", "[d", vim.diagnostic.goto_prev)
      vim.keymap.set("n", "]d", vim.diagnostic.goto_next)
    end,
  },
}
