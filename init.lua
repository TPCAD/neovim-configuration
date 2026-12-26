vim.loader.enable() -- cache lua module to load neovim fastly

vim.g.mapleader = ";"
vim.g.maplocalleader = "\\"

vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)

-- local utils = require("utils")
--
-- -- Searching system clipboard would cost a lot of time, especially in WSL.
-- -- Specify clipboard to speed up the startup time.
-- vim.g.clipboard = utils.clipboard

if not vim.g.vscode then
  require("options")
  require("autocmd")
  require("keymaps")
  require("folding")
  require("plugins")
  require("lsp")
--   require("dioptra.terminal")
--   require("dioptra.ensure_installed")
else
  require("vscodeonly")
end
