-- Keymaps (formerly the "mapping" section of init.vim).
-- Telescope find_* keymaps live in lua/plugins.lua as lazy-load triggers.
local map = vim.keymap.set
local golang = require("config.golang")

-- set up jj as mode switch
map({ "i", "c" }, "jj", "<Esc>")

-- Better buffer controls
-- Open a new empty buffer
map("n", "<leader>T", "<cmd>enew<cr>")

map("n", "<leader>n", "<cmd>bnext<cr>")
map("n", "<leader>p", "<cmd>bprevious<cr>")
map("n", "<leader>w", "<cmd>bwipeout<cr>")

-- Remap ^z to suspend the session, then redraw on resume. Should fix drawing
-- issues in tmux and doing ^z/fg.
-- NOTE: `noremap` covers Normal/Visual/Select/Operator-pending modes.
map({ "n", "v", "x", "s", "o" }, "<C-z>", ":suspend | redraw!<cr>")

-- Easier to remember jumplist commands
map("n", "gb", "<C-o>")
map("n", "gf", "<C-i>")

-- disable vim's autoincrement/decrement
-- NOTE: `map` covers Normal/Visual/Select/Operator-pending modes.
map({ "n", "v", "x", "s", "o" }, "<C-a>", "<Nop>")
map({ "n", "v", "x", "s", "o" }, "<C-x>", "<Nop>")

-- Calculate the current Go package and search it for symbols.
map("n", "<leader>fs", golang.go_pkg_symbols, { silent = true, desc = "Go package symbols" })
