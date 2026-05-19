return {
  {
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup()
    end
  },
  {
    "williamboman/mason-lspconfig.nvim",
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = {"lua_ls", "clangd"}
      })
    end
  },
  {
    "neovim/nvim-lspconfig", 
    config = function()
      vim.lsp.enable("lua_ls", {
        settings = {
          Lua = {
            diagnostics = {globals = {"vim"}}
          }
        }
      })
      vim.lsp.enable("lua_ls")

      --cpp
      -- Register clangd configuration
      vim.lsp.config("clangd", {
        cmd = {
          "clangd",
          "--clang-tidy",
          "--background-index",
          "--compile-commands-dir=build",
        },
        filetypes = { "c", "cpp" },
        root_markers = { ".git", "compile_commands.json" },
        init_options = {
          fallbackFlags = {"-std=c++17"},
        },
      })

      -- Enable clangd
    end
  }
}

