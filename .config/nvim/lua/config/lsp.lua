-- LSP configuration (formerly the "LSP configuration" section of init.vim).
-- Server configs for gopls live in lsp/gopls.lua (picked up automatically by
-- vim.lsp.config in Neovim 0.11+).

-- Use an on_attach function to only map the following keys
-- after the language server attaches to the current buffer.
local on_attach = function(_, bufnr)
  -- Enable completion triggered by <c-x><c-o>
  vim.bo[bufnr].omnifunc = "v:lua.vim.lsp.omnifunc"

  -- Mappings.
  local opts = { noremap = true, silent = true, buffer = bufnr }

  -- See `:help vim.lsp.*` for documentation on any of the below functions
  local map = function(lhs, rhs)
    vim.keymap.set("n", lhs, rhs, opts)
  end

  map("ga", "<cmd>lua require('go.alternate').switch({bang=true}, 'vsplit')<CR>")
  map("gd", "<cmd>lua vim.lsp.buf.definition()<CR>")
  map("K", "<cmd>lua vim.lsp.buf.hover()<CR>")
  map("gi", "<cmd>lua vim.lsp.buf.implementation()<CR>")
  map("gr", "<cmd>lua vim.lsp.buf.references(nil, {loclist = true})<CR>")
  map("<C-k>", "<cmd>lua vim.lsp.buf.signature_help()<CR>")
  map("<leader>s", "<cmd>lua vim.lsp.buf.document_symbol()<CR>")
  map("<leader>S", "<cmd>lua vim.lsp.buf.workspace_symbol()<CR>")
  map("<space>wa", "<cmd>lua vim.lsp.buf.add_workspace_folder()<CR>")
  map("<space>wr", "<cmd>lua vim.lsp.buf.remove_workspace_folder()<CR>")
  map("<space>wl", "<cmd>lua print(vim.inspect(vim.lsp.buf.list_workspace_folders()))<CR>")
  map("<space>D", "<cmd>lua vim.lsp.buf.type_definition()<CR>")
  map("<space>rn", "<cmd>lua vim.lsp.buf.rename()<CR>")
  map("<space>ca", "<cmd>lua vim.lsp.buf.code_action()<CR>")
  map("<space>cl", "<cmd>lua vim.lsp.codelens.run()<CR>")
  map("<space>e", "<cmd>lua vim.diagnostic.open_float()<CR>")
  -- NOTE: init.vim had count=1 for both, sending both to the *next* diagnostic;
  -- [d jumps to the previous one here.
  map("[d", "<cmd>lua vim.diagnostic.jump({count=-1, float=true})<CR>")
  map("]d", "<cmd>lua vim.diagnostic.jump({count=1, float=true})<CR>")
  map("<space>q", "<cmd>lua vim.diagnostic.setqflist()<CR>")
  map("<space>f", "<cmd>lua vim.lsp.buf.format()<CR>")
  -- TODO: setup a keymap to invoke GoCodeLenAct from go.nvim so CodeLenses can be triggered. It provides a nicer menu than the built-in LSP one.
end

vim.lsp.config("*", {
  flags = {
    debounce_text_changes = 150,
  },
  on_attach = on_attach,
})

-- nvim-lspconfig (loaded eagerly in lua/plugins.lua) provides the default
-- configs for these servers. gopls' settings come from lsp/gopls.lua.
local servers = {
  "gopls", -- Configured in .config/nvim/lsp/gopls.lua
  "pyright",
}

vim.lsp.enable(servers)
