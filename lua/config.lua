-- === Theme ===
vim.cmd[[colorscheme gruvbox]]

-- === Nvim-tree (file explorer) ===
require("nvim-tree").setup({})
vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>", { desc = "Toggle file explorer" })

-- === Lualine (status bar) ===
require("lualine").setup({ options = { theme = "tokyonight" } })

-- === Bufferline (tabs) ===
require("bufferline").setup({})
vim.keymap.set("n", "<leader>1", "<Cmd>BufferLineGoToBuffer 1<CR>")
vim.keymap.set("n", "<leader>2", "<Cmd>BufferLineGoToBuffer 2<CR>")
vim.keymap.set("n", "<leader>3", "<Cmd>BufferLineGoToBuffer 3<CR>")
vim.keymap.set("n", "<leader>4", "<Cmd>BufferLineGoToBuffer 4<CR>")

-- === Telescope (search) ===
local builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader>ff", builtin.find_files, {})
vim.keymap.set("n", "<leader>fg", builtin.live_grep, {})

-- === Mason (LSP installer) ===
require("mason").setup()
require("mason-lspconfig").setup({
  ensure_installed = { "ts_ls", "html", "cssls", "jsonls" },
})

-- === LSP Setup (Node.js) ===
local lspconfig = require("lspconfig")
lspconfig.ts_ls.setup({
  capabilities = require("cmp_nvim_lsp").default_capabilities(),
})

-- === Autocomplete (nvim-cmp) ===
local cmp = require("cmp")
cmp.setup({
  snippet = {
    expand = function(args)
      require("luasnip").lsp_expand(args.body)
    end,
  },
  mapping = cmp.mapping.preset.insert({
    ["<C-Space>"] = cmp.mapping.complete(),
    ["<CR>"] = cmp.mapping.confirm({ select = true }),
  }),
  sources = cmp.config.sources({
    { name = "nvim_lsp" },
  }),
})

-- === Treesitter ===
require("nvim-treesitter.configs").setup({
  ensure_installed = { "lua", "javascript", "typescript", "json", "html", "css" },
  highlight = { enable = true },
})
