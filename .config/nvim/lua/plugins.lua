-- Plugin specs for lazy.nvim (formerly vim-plug in init.vim).
return {
  -- git integration
  -- FugitiveStatusline() is used in 'statusline', so it must be loaded eagerly.
  { "tpope/vim-fugitive", lazy = false },
  -- builds on fugitive to work with github
  { "tpope/vim-rhubarb", lazy = false },

  -- A tabline interface
  {
    "akinsho/bufferline.nvim",
    version = "*",
    event = "VeryLazy",
    config = function()
      require("bufferline").setup({})
    end,
  },

  -- Needed for Telescope
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      -- Better telescope sorting
      { "nvim-telescope/telescope-fzy-native.nvim", build = "make" },
    },
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
      { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Live grep" },
      { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
      { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help tags" },
      { "<leader>fi", "<cmd>Telescope lsp_implementations<cr>", desc = "LSP implementations" },
      { "<leader>fS", "<cmd>Telescope lsp_dynamic_workspace_symbols<cr>", desc = "Workspace symbols" },
    },
    config = function()
      -- Set up telescope for quick sorting
      require("telescope").setup({
        extensions = {
          fzy_native = {
            override_generic_sorter = false,
            override_file_sorter = true,
          },
        },
      })
      require("telescope").load_extension("fzy_native")
    end,
  },

  -- Telescope uses tree-sitter as an info source.
  -- `main` branch (incompatible rewrite): highlighting and indentation are
  -- NOT enabled by setup(); they are wired up via FileType autocmds in
  -- lua/config/autocmds.lua. Requires Neovim 0.12+ and tree-sitter-cli.
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      -- Defaults install parsers/queries into stdpath('data')/site.
      require("nvim-treesitter").setup({})
      -- No-op for parsers that are already installed and up to date.
      require("nvim-treesitter").install({
        "go",
        "rust",
        "python",
        "toml",
        "json",
        "yaml",
        "html",
        "vim",
        "bash",
        -- markdown_inline is required for highlighting code in markdown (injections)
        "markdown",
        "markdown_inline",
      })
    end,
  },

  { "altercation/vim-colors-solarized" },
  -- colorscheme: loaded eagerly with high priority so it's available when
  -- options.lua runs and before any UI is drawn.
  {
    "morhetz/gruvbox",
    lazy = false,
    priority = 1000,
    config = function()
      vim.o.background = "dark"
      vim.cmd.colorscheme("gruvbox")
    end,
  },

  { "itspriddle/vim-shellcheck", ft = { "sh", "bash" } },

  {
    "ray-x/go.nvim",
    lazy = false,
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
      "ray-x/guihua.lua",
    },
    config = function()
      require("go").setup({})
    end,
  },

  { "mrcjkb/rustaceanvim", lazy = false },

  { "ibhagwan/fzf-lua" },

  {
    "cuducos/yaml.nvim",
    ft = { "yaml", "bu", "butane" },
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
    },
    config = function()
      require("yaml_nvim").setup({ ft = { "yaml", "bu", "butane" } })
    end,
  },

  -- Provides the default lsp/*.lua server configs used by vim.lsp.enable().
  { "neovim/nvim-lspconfig", lazy = false },
}
