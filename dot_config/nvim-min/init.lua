
-- leader 键设为空格（必须放在 lazy.setup 之前）
vim.g.mapleader = " "

-- lazy.vim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    {
        "williamboman/mason.nvim",
        opts = {}
    },
    {
        "williamboman/mason-lspconfig.nvim",
        dependencies = { "neovim/nvim-lspconfig", "williamboman/mason.nvim" },
        opts = {
            ensure_installed = {"lua_ls", "pyright", "ruff", "rust_analyzer"},
        },
    },
    {
        "saghen/blink.cmp",
        version = "1.*",
        opts = {
            keymap = { preset = "default" },
            sources = { default = { "lsp", "path", "buffer" } },
        },
    },
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        build = ":TSUpdate",
        config = function()
            require("nvim-treesitter").install({ "python", "lua", "rust", "markdown", "json", "toml" })
        end,
    },
    {
        "stevearc/aerial.nvim",
        opts = {
            layout = { 
                default_direction = "left",
                min_width = 30,
                max_width = { 50, 0.3 }, -- 最宽 50 列或屏幕宽度的 30%
                resize_to_content = true,
            },
        },
        keys = {
            { "<leader>o", "<cmd>AerialToggle!<cr>", desc = "Toggle Outline" },
        },
    },
    {
        "echasnovski/mini.map",
        config = function()
            local map = require("mini.map")
            map.setup({
                integrations = {
                    map.gen_integration.builtin_search(),
                    map.gen_integration.diagnostic(),
                },
            })
            vim.keymap.set("n", "<leader>m", map.toggle, { desc = "Toggle Minimap" })
        end,
    },

})

-- move
-- 上下移动按视觉行（带数字如 5j 时仍按真实行跳）
vim.keymap.set({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
vim.keymap.set({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
vim.keymap.set({ "n", "x" }, "<Down>", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
vim.keymap.set({ "n", "x" }, "<Up>", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })

-- 行首 / 非空行首 / 行尾也按视觉行
vim.keymap.set({ "n", "x" }, "0", "g0")
vim.keymap.set({ "n", "x" }, "^", "g^")
vim.keymap.set({ "n", "x" }, "$", "g$")


-- display
vim.opt.number = true
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"
vim.opt.scrolloff = 8
vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.breakindent = true
vim.opt.termguicolors = true

-- tab
vim.opt.tabstop = 4
vim.opt.shiftwidth = 0
vim.opt.softtabstop = -1
vim.opt.expandtab = true
vim.opt.smartindent = true

-- search
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true

-- clipboard and file
vim.opt.clipboard = "unnamedplus"
vim.opt.undofile = true
vim.opt.swapfile = false
vim.opt.updatetime = 250


vim.api.nvim_create_autocmd("FileType", {
    callback = function()
        vim.opt_local.formatoptions:remove({"r"})
        if pcall(vim.treesitter.start) then
            vim.wo.foldmethod = "expr"
            vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
        end
    end,
})

-- 折叠
vim.opt.foldmethod = "indent"
vim.opt.foldlevel = 99
vim.opt.foldenable = true

vim.keymap.set("n", "<leader>h", "<C-w>h") -- 空格+h 去左边窗口
vim.keymap.set("n", "<leader>j", "<C-w>j") -- 空格+j 去下边窗口
vim.keymap.set("n", "<leader>k", "<C-w>k") -- 空格+k 去上边窗口
vim.keymap.set("n", "<leader>l", "<C-w>l") -- 空格+l 去右边窗口
vim.keymap.set("n", "<leader>q", "<C-w>c")

-- LSP
vim.diagnostic.config({
    virtual_text = true,
})

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function (ev)
        local map = function (lhs, rhs)
            vim.keymap.set("n", lhs, rhs, {buffer = ev.buf })
        end
        map("gd", vim.lsp.buf.definition)
        map("gD", vim.lsp.buf.declaration)
        map("[d", function () vim.diagnostic.jump({ count = -1 }) end)
        map("]d", function () vim.diagnostic.jump({ count = 1 }) end)
    end,
})

