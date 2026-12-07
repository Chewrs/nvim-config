-- ==================================================
-- 1. General Settings
-- ==================================================

vim.g.mapleader = " "

-- Line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- Indentation
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = false
vim.opt.autoindent = true
vim.opt.smartindent = true

-- Search
vim.opt.hlsearch = true
vim.opt.incsearch = true
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Editing
vim.opt.backspace = { "indent", "eol", "start" }
vim.opt.undofile = true

-- Window behavior
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"


-- ==================================================
-- 2. Clipboard
-- ==================================================

-- Disable automatic OSC 52 capability detection
local termfeatures = vim.g.termfeatures or {}
termfeatures.osc52 = false
vim.g.termfeatures = termfeatures

-- Use OSC 52 over SSH
if vim.env.SSH_TTY or vim.env.SSH_CONNECTION then
    vim.g.clipboard = "osc52"
end

vim.opt.clipboard = "unnamedplus"


-- ==================================================
-- 3. Plugin Management
-- ==================================================

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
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

-- Plugins
require("lazy").setup({
    -- File explorer
    {
        "nvim-tree/nvim-tree.lua",
        config = function()
            require("nvim-tree").setup({
                view = {
                    side = "right",
                    width = 30,
                },
            })
        end,
    },

    -- Buffer tabs
    {
        "akinsho/bufferline.nvim",
        config = function()
            require("bufferline").setup()
        end,
    },

    -- Fuzzy finder
    {
        "junegunn/fzf",
        build = "./install --bin",
    },

    {
        "junegunn/fzf.vim",
        dependencies = { "junegunn/fzf" },
    },

    -- AI completion
    {
        "github/copilot.vim",
        event = "InsertEnter",
    },

    -- Syntax highlighting
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        lazy = false,
        build = ":TSUpdate",
        config = function()
            require("nvim-treesitter").install({
                "c", "cpp", "python", "lua",
                "bash", "fish", "rust", "go",
                "javascript", "typescript",
                "html", "css", "json", "yaml",
                "toml", "dockerfile", "sql",
                "markdown", "markdown_inline",
                "vim", "vimdoc",
            })

            vim.api.nvim_create_autocmd("FileType", {
                callback = function(args)
                    pcall(vim.treesitter.start, args.buf)
                end,
            })
        end,
    },
	{
		"lewis6991/gitsigns.nvim",
		opts = {},
	},
})


-- ==================================================
-- 4. Appearance
-- ==================================================

vim.opt.termguicolors = true
vim.cmd.colorscheme("habamax")


-- ==================================================
-- 5. Keymaps
-- ==================================================

-- Escape
vim.keymap.set("i", "jk", "<Esc>")
vim.keymap.set("t", "jk", [[<C-\><C-n>]])

-- Window navigation
vim.keymap.set("n", "<leader>.", "<C-w>w")

-- Scrolling
vim.keymap.set("n", "J", "<C-d>zz")
vim.keymap.set("n", "K", "<C-u>zz")

-- File explorer
vim.keymap.set("n", "<leader>'", ":NvimTreeToggle<CR><C-w>p")

-- Buffer navigation
vim.keymap.set("n", "<leader>h", ":BufferLineCyclePrev<CR>")
vim.keymap.set("n", "<leader>l", ":BufferLineCycleNext<CR>")
vim.keymap.set("n", "<leader>x", ":bprevious | bdelete #<CR>")

-- Terminal
vim.keymap.set("n", "<leader>t", ":tabnew | terminal<CR>")

-- Fuzzy finder
vim.keymap.set("n", "<leader>ff", ":Files<CR>")
vim.keymap.set("n", "<leader>fg", ":Rg<CR>")

-- File operations
vim.keymap.set("n", "<leader>q", ":qa<CR>")
vim.keymap.set("n", "<leader>wq", ":wqa<CR>")
vim.keymap.set("n", "<leader>s", ":w<CR>")

-- Delete without yanking
vim.keymap.set("n", "<leader>d", '"_d')
vim.keymap.set("v", "<leader>d", '"_d')

-- Workspace layout
vim.keymap.set("n", "<leader>`", function()
    require("nvim-tree.api").tree.open()
    vim.cmd("tabnew")
    vim.cmd("terminal")
    vim.cmd("tabprevious")
    vim.cmd("wincmd w")
end)
