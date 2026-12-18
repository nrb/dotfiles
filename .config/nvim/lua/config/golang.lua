-- Go-specific helpers (formerly embedded in the lua heredoc in init.vim).
local M = {}

-- Fix up go imports on save, then format.
-- Call via a BufWritePre autocmd.
function M.goimports()
  local bufnr = vim.api.nvim_get_current_buf()

  -- Offset encoding of the first attached client (used for the workspace edit).
  local enc = "utf-16"
  for _, client in ipairs(vim.lsp.get_clients({ bufnr = bufnr })) do
    enc = client.offset_encoding or "utf-16"
    break
  end

  local params = vim.lsp.util.make_range_params(0, enc)
  params.context = { only = { "source.organizeImports" } }

  -- buf_request_sync defaults to a 1000ms timeout. Depending on your
  -- machine and codebase, you may want longer. Note the additional
  -- argument at the end:
  --   vim.lsp.buf_request_sync(bufnr, "textDocument/codeAction", params, 3000)
  local result = vim.lsp.buf_request_sync(bufnr, "textDocument/codeAction", params)
  for _, res in pairs(result or {}) do
    for _, action in pairs(res.result or {}) do
      local edit = action.edit
      if edit then
        vim.lsp.util.apply_workspace_edit(edit, enc)
      end
    end
  end
  vim.lsp.buf.format({ bufnr = bufnr, async = false })
end

-- Calculate the current Go package, and search it for symbols.
function M.go_pkg_symbols()
  -- % - current buffer
  -- p - full path
  -- h - head (everything but file name)
  -- t - tail (last directory in path)
  local pkg = vim.fn.expand("%:p:h:t")

  -- path_display is an option for the entry_maker. It turns off file path display.
  -- symbol_width is an option for the entry_maker. Default is 25; make it longer
  -- because the package name is prepended to symbols.
  -- see telescope/lua/telescope/make_entry.lua
  require("telescope.builtin").lsp_workspace_symbols({
    query = pkg,
    path_display = { "hidden" },
    symbol_width = 60,
  })
end

return M
