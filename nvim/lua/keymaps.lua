-- Telescope
local telescope = require("telescope.builtin")

vim.keymap.set("n", "<leader>ff", telescope.find_files, { desc = "ファイル名を検索" })
vim.keymap.set("n", "<leader>fg", telescope.live_grep,  { desc = "ファイルの中身を検索" })
vim.keymap.set("n", "<leader>fb", telescope.buffers,    { desc = "バッファを検索" })
