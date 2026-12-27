-- Local WESL syntax plugin; its parser and queries live in stdpath('data') .. '/site'.
local wesl_path = vim.fn.expand('~/projets/perso/nvim-wesl-syntax')
if vim.uv.fs_stat(wesl_path .. '/plugin/wesl.lua') then
    vim.opt.runtimepath:prepend(wesl_path)
end

vim.pack.add({
    {
        src = 'https://github.com/mrcjkb/rustaceanvim',
        -- To avoid being surprised by breaking changes,
        -- I recommend you set a version range
        version = vim.version.range('^9')
    },
    -- "https://github.com/neovim/nvim-lspconfig",
    -- "https://github.com/hrsh7th/cmp-nvim-lsp",
    -- "https://github.com/hrsh7th/cmp-buffer",
    -- "https://github.com/hrsh7th/cmp-path",
    -- "https://github.com/hrsh7th/cmp-nvim-lua",
    -- "https://github.com/hrsh7th/cmp-nvim-lsp-signature-help",
    -- "https://github.com/hrsh7th/cmp-cmdline",
    -- "https://github.com/hrsh7th/cmp-emoji",
    -- "https://github.com/hrsh7th/nvim-cmp", -- For vsnip users.
    -- "https://github.com/hrsh7th/cmp-vsnip",
    -- "https://github.com/hrsh7th/vim-vsnip", -- Typescript syntax
    "https://github.com/leafgarland/typescript-vim", -- Git Integration
    "https://github.com/tpope/vim-fugitive", -- Fugitive Github plugin
    -- "https://github.com/tpope/vim-rhubarb",
    -- Advanced Vim Targets (/!\ Will override some basic ones)
    -- "https://github.com/wellle/targets.vim",
    -- Vim Session handling
    -- "https://github.com/tpope/vim-obsession",
    -- NERDTree
    "https://github.com/scrooloose/nerdtree",
    -- "https://github.com/Xuyuanp/nerdtree-git-plugin",
    "https://github.com/PhilRunninger/nerdtree-buffer-ops",
    "https://github.com/scrooloose/nerdcommenter", -- .editorconfig support
    "https://github.com/editorconfig/editorconfig-vim", -- Indent guide
    "https://github.com/preservim/vim-indent-guides", -- Region Expansion
    "https://github.com/terryma/vim-expand-region",

    -- Surrounding plugin (to add quotes/parens/brackets around stuff)
    "https://github.com/tpope/vim-surround", -- Best status bar ever
    "https://github.com/vim-airline/vim-airline",

    -- Conquer of Code (Completion and LSP support)
    {src = 'https://github.com/neoclide/coc.nvim', branch = 'release'},

    -- Ack support
    -- Beware ! git.fsck might not like this plugin. Use manual install if needed:
    -- git clone --config transfer.fsckobjects=false https://github.com/mileszs/ack.vim.git ~/.vim/bundle/ack.vim
    -- "https://github.com/mileszs/ack.vim",

    -- Better substitution: use S instead of s and never look back !
    "https://github.com/tpope/vim-abolish", -- Easy motion
    "https://github.com/easymotion/vim-easymotion", -- Code formatting
    "https://github.com/sbdchd/neoformat", -- Javascript syntax highlighting
    "https://github.com/pangloss/vim-javascript",
    "https://github.com/othree/jsdoc-syntax.vim", -- Better swap file handling
    "https://github.com/gioele/vim-autoswap",
    -- Async library for Vim (not required on Vim8 but required on Neovim ?)
    "https://github.com/Shougo/vimproc.vim", -- Easy HTML writing
    "https://github.com/mattn/emmet-vim",
    -- Increment/Decrement in Visual Block mode
    "https://github.com/vim-scripts/VisIncr",

    -- {"https://github.com/catppuccin/nvim", {['as'] = 'catppuccin'}},
    "https://github.com/sphamba/smear-cursor.nvim",
    "https://github.com/ellisonleao/gruvbox.nvim",
    "https://github.com/nvim-lua/plenary.nvim",
    "https://github.com/epwalsh/obsidian.nvim",
    "https://github.com/nvim-telescope/telescope.nvim",
    -- {"https://github.com/nvim-telescope/telescope-fzf-native.nvim", {['build']='make'}}

    "https://github.com/fatih/vim-go",
    "https://github.com/iamcco/markdown-preview.nvim",
})

-- require("vim_cmp")
require("coc")
require("hardtime")
require("leader")
require("merge_tool")
require("miscellaneous")
require("neoformat")
require("rust")
require("nerdtree")
require("setup_obsidian")
-- require("which-key")
