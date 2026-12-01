vim.pack.add({
  { src = "https://github.com/nvim-lua/plenary.nvim" },
  {
    src = "https://github.com/nvim-telescope/telescope.nvim",
    version = vim.version.range("*"),
  },
})

require("telescope").setup({})

-- プレビュー内の長い行を折り返す
vim.api.nvim_create_autocmd("User", {
  group = vim.api.nvim_create_augroup("TelescopePreviewWrap", { clear = true }),
  pattern = "TelescopePreviewerLoaded",
  callback = function()
    vim.wo.wrap = true
  end,
})

