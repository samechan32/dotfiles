local options = {
	number = true,
	relativenumber = true,
	clipboard = "unnamedplus",
	hlsearch = true,
	incsearch = true,
	ignorecase = true,
	smartcase = true,
	shiftwidth = 4,
	winblend = 50,
	pumblend = 50,
}

for k,v in pairs(options) do
	vim.opt[k] = v
end

vim.g.mapleader = " "
