-- Autocmds (formerly the `autocmd` lines in init.vim).
local golang = require("config.golang")

local group = vim.api.nvim_create_augroup("user_config", { clear = true })

-- Format Go / JS files on save.
vim.api.nvim_create_autocmd("BufWritePre", {
  group = group,
  pattern = { "*.go", "*.js" },
  callback = function()
    vim.lsp.buf.format()
  end,
  desc = "Format on save",
})

-- Fix up go imports on save (runs after the format autocmd above).
vim.api.nvim_create_autocmd("BufWritePre", {
  group = group,
  pattern = "*.go",
  callback = function()
    golang.goimports()
  end,
  desc = "goimports on save",
})

vim.api.nvim_create_autocmd("FileType", {
  group = group,
  -- NOTE: init.vim used "js", which is not a filetype and never matched;
  -- the actual filetype for .js files is "javascript".
  pattern = { "go", "javascript" },
  callback = function()
    vim.bo.omnifunc = "v:lua.vim.lsp.omnifunc"
  end,
  desc = "Use vim.lsp.omnifunc",
})
