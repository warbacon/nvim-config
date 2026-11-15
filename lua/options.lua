vim.g.mapleader = " "

vim.o.number = true
vim.o.relativenumber = true
vim.o.signcolumn = "yes"
vim.o.cursorline = true
vim.o.cursorlineopt = "number"

vim.o.sidescrolloff = 3
vim.o.scrolloff = 5
vim.o.wrap = false

vim.o.expandtab = true
vim.o.shiftwidth = 4
vim.o.tabstop = 4
vim.o.softtabstop = -1

vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.undofile = true

vim.o.splitright = true
vim.o.splitbelow = true

vim.o.foldtext = ""
vim.o.foldlevel = 99
vim.o.foldmethod = "expr"
vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"

vim.o.list = true
vim.opt.listchars = {
	tab = "  ",
	trail = "·",
	nbsp = "+",
}

vim.opt.shortmess:append("I")

vim.opt.fillchars = {
	foldopen = "",
	foldclose = "",
	fold = " ",
	foldsep = " ",
	foldinner = " ",
	diff = "╱",
	eob = " ",
}

vim.opt.wildignore:append({
	"*/node_modules/*",
	"*/dist/*",
	"*/build/*",
	"*/target/*",
})

if vim.fn.has("win32") == 1 and vim.fn.executable("pwsh") == 1 then
	vim.o.shelltemp = false
	vim.o.shell = "pwsh"
	vim.o.shellcmdflag = table.concat({
		"-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command ",
		"[Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.UTF8Encoding]::new();",
		"$PSDefaultParameterValues['Out-File:Encoding']='utf8';",
		"$PSStyle.OutputRendering = 'PlainText';",
	})
	vim.o.shellpipe = "> %s 2>&1"
	vim.o.shellquote = ""
	vim.o.shellxquote = ""
	vim.env.__SuppressAnsiEscapeSequences = "1"
end
