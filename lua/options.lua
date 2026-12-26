vim.o.number = true -- line number
vim.o.relativenumber = true -- relative line number

vim.o.confirm = true -- asking instead raise error(like `:q`)

vim.o.cursorline = true -- highlight current line

-- vim.o.scrolloff = 10

vim.o.mouse = "a" -- enable mouse support in all mode

vim.o.breakindent = true -- indent for wrapped line

vim.o.showmode = false -- don't show mode in cmdline

vim.o.laststatus = 3 -- only one status

vim.o.signcolumn = "yes" -- keep signcolumns on

vim.o.ignorecase = true -- case-insensitive while searching
vim.o.smartcase = true -- unless one or more capital letters

-- write swap file to disk if no operations after `updatetime` milliseconds
-- Also used for 'CursorHold' autocommand event
vim.o.updatetime = 250

vim.o.timeout = false -- decrease mapped sequence wait time
vim.o.timeoutlen = 300

-- display whitespace character
vim.o.list = true
vim.opt.listchars:append("space:⋅")

-- vim.opt.colorcolumn = "80" -- highlight 80th column

vim.o.exrc = true -- enable local vim config file

vim.o.termguicolors = true -- enable terminal color

vim.o.winborder = "rounded" -- rounded border for floating window

-- indent
vim.opt.expandtab = true -- use space when <Tab> is inserted
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.smartindent = true

-- disable netrw
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
