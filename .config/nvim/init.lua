-- init.lua — migrated from init.vim (kept in place).
-- Plugin manager: lazy.nvim (see lua/plugins.lua).

-- Leader keys must be set before any plugin loads.
vim.g.mapleader = " "

require("config.options")

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup("plugins")

require("config.autocmds")
require("config.keymaps")
require("config.lsp")
