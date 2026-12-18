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

-- Treesitter highlighting and indentation. The nvim-treesitter `main` branch
-- (a full rewrite) does NOT enable these automatically; see :h treesitter-highlight.
vim.api.nvim_create_autocmd("FileType", {
  group = group,
  callback = function(args)
    local buf = args.buf
    local ft = vim.bo[buf].filetype
    local lang = vim.treesitter.language.get_lang(ft)
    if lang then
      pcall(function()
        -- Only start if the parser is available; avoids errors for unsupported filetypes.
        if vim.treesitter.language.add(lang) then
          -- Disables regex syntax highlighting for the buffer by default.
          vim.treesitter.start(buf, lang)
        end
      end)
    end
    -- Treesitter-based indentation (experimental upstream). Returns -1
    -- (fall back to default indent) when no parser is available.
    vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
  desc = "Enable treesitter highlighting and indentation",
})
