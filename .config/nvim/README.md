# Neovim configuration

Personal Neovim setup. This directory is both the dotfiles copy of
`~/.config/nvim` and (via `mise run bootstrap`) the live configuration, so
changes here take effect immediately.

The original pre-Lua configuration is kept in `init.vim.bak` for reference.
It is not loaded — Neovim only reads `init.lua`.

## Layout

    init.lua                Entry point: sets <leader>, bootstraps lazy.nvim,
                            loads the modules in lua/config/
    init.vim.bak            Old Vimscript config, kept for reference only
    lazy-lock.json          Pinned plugin commits (managed by lazy.nvim; commit it)
    lua/plugins.lua         Plugin specs (the old vim-plug list)
    lua/config/options.lua  Editor options (`vim.opt`) and statusline
    lua/config/keymaps.lua  Normal-mode mappings
    lua/config/autocmds.lua Autocmds, including the treesitter highlighting/indent hook
    lua/config/lsp.lua      LSP on_attach + vim.lsp.enable({ "gopls", "pyright" })
    lua/config/golang.lua   goimports-on-save and package-symbol search helpers
    lsp/gopls.lua           gopls settings (picked up by vim.lsp.enable automatically)

`lua/plugins.lua` is the only file you should need to touch to add, remove or
configure plugins. `lua/config/` holds everything that isn't a plugin spec.

## Requirements

- Neovim 0.12+ (tested on 0.13) — required by nvim-treesitter's `main` branch
- git, tar, curl
- `tree-sitter` CLI (0.26.1+) — builds treesitter parsers
- C compiler and `make` — parser compilation and telescope's fzy sorter
- `ripgrep` — Telescope's `live_grep`
- Language servers for LSP: `gopls` and `pyright` (`npm i -g pyright`)
- `shellcheck` for shell-file linting

## Managing plugins

[lazy.nvim](https://github.com/folke/lazy.nvim). On first launch `init.lua`
clones it into `stdpath("data")/lazy/lazy.nvim` and installs every spec in
`lua/plugins.lua`. Nothing else to set up.

Useful commands (run inside Neovim):

    :Lazy              Status UI for every plugin (press ? for the key help)
    :Lazy check        Check for available updates without installing
    :Lazy update       Update all plugins and rewrite lazy-lock.json
    :Lazy sync         Install missing + update + remove unused plugins
    :Lazy restore      Check plugins out exactly as pinned in lazy-lock.json
    :Lazy clean        Remove plugins no longer in lua/plugins.lua
    :Lazy log          Show what changed recently

Headless/CI:

    nvim --headless "+Lazy! sync" +qa

## Updating plugins

1. `:Lazy check` to see what's outdated.
2. `:Lazy update` to pull everything and update the lockfile.
3. Review, then **commit `lazy-lock.json`**. It pins the exact commit of every
   plugin and is the source of truth; without it, machines drift.
4. To reproduce a machine exactly, clone the dotfiles and run
   `nvim --headless "+Lazy! restore" +qa` (or just `:Lazy restore`).

### Treesitter parsers

Updating the `nvim-treesitter` plugin automatically rebuilds parsers via its
`build = ":TSUpdate"` hook. If highlighting breaks after an update, run
`:TSUpdate` manually. Parsers are installed into
`~/.local/share/nvim/site/parser/` (not the plugin directory).

To add a language, extend the `install({ ... })` list in
`lua/plugins.lua` (or run `:TSInstall <lang>` once). `markdown` additionally
needs `markdown_inline` for code/emphasis via injections. Highlighting and
indentation for any installed language are enabled by the `FileType` autocmd
in `lua/config/autocmds.lua` — no per-language setup needed. Note that
indentation is flagged experimental upstream; delete that autocmd part if it
misbehaves.

### Adding or removing a plugin

Add or delete the spec in `lua/plugins.lua`, then `:Lazy sync`. Minimal spec —
load at startup:

    { "owner/repo" }

Lazy-load by filetype / command / key / event:

    { "owner/repo", ft = "go" }
    { "owner/repo", cmd = "SomeCommand" }
    { "owner/repo", keys = { { "<leader>x", "<cmd>SomeCommand<cr>" } } }
    { "owner/repo", event = "VeryLazy" }

Pass `opts = { ... }` to call `require(...).setup(opts)` automatically, or a
`config = function() ... end` for custom setup. See `:h lazy.nvim`.

## Other notes

- Telescope is bound to `<leader>ff` (files), `<leader>fg` (live grep),
  `<leader>fb` (buffers), `<leader>fh` (help tags), `<leader>fi` (implementations),
  `<leader>fS` (workspace symbols) and `<leader>fs` (Go package symbols).
- The repo-root `update_vim_plugins.sh` updates the git submodules under
  `.vim/` (the legacy Vim config). It does **not** update anything for this
  Neovim config.
- `~/.vim/plugged/` (vim-plug's install dir) is left over from the old setup
  and is no longer used.
- Don't edit `init.vim.bak`; it's a historical reference.
