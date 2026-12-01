vim.pack.add({
  { src = "https://github.com/mason-org/mason.nvim" },
  { src = "https://github.com/neovim/nvim-lspconfig" },
  { src = "https://github.com/mason-org/mason-lspconfig.nvim" },
})

require("mason").setup()

require("mason-lspconfig").setup({
  ensure_installed = { "rust_analyzer", "pyright", "clangd" },
  automatic_enable = false,
})

-- 補完に対応した LSP が接続したバッファで、自動補完を有効にする
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("LspAutoCompletion", { clear = true }),
  callback = function(event)
    local client = vim.lsp.get_client_by_id(event.data.client_id)
    if client and client:supports_method("textDocument/completion", event.buf) then
      local options = vim.bo[event.buf]
      options.complete = "o"
      options.completeopt = "menu,menuone,noselect"
      options.autocomplete = true
    end
  end,
})

vim.lsp.enable({"rust_analyzer", "pyright", "clangd"})

-- エラーや警告を該当行の右側に表示する
vim.diagnostic.config({
  virtual_text = true,
})
