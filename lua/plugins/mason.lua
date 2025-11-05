return {
  "williamboman/mason.nvim",
  dependencies = { "williamboman/mason-lspconfig.nvim", "neovim/nvim-lspconfig" },
  config = function()
    require("mason").setup()
    require("mason-lspconfig").setup({
      ensure_installed = { "ts_ls", "html", "cssls", "jsonls" },
    })

    local lspconfig = require("lspconfig")
    lspconfig.ts_ls.setup({
      capabilities = require("cmp_nvim_lsp").default_capabilities(),
    })
  end,
}
