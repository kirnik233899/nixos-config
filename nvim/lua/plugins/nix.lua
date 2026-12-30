return {
  { "mason-org/mason.nvim", enabled = false },
  { "mason-org/mason-lspconfig.nvim", enabled = false },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        nixd = { mason = false },
        lua_ls = { mason = false },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters = {
        nixfmt = { prepend_args = { "--strict" } },
      },
      formatters_by_ft = {
        nix = { "nixfmt" },
        lua = { "stylua" },
      },
    },
  },
}
