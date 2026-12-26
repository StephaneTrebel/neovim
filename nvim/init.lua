-- Local WESL syntax plugin; its parser and queries live in stdpath('data') .. '/site'.
local wesl_path = vim.fn.expand('~/projets/perso/nvim-wesl-syntax')
if vim.uv.fs_stat(wesl_path .. '/plugin/wesl.lua') then
    vim.opt.runtimepath:prepend(wesl_path)
end

require("vim-plug")

require("vim_cmp")
require("coc")
require("hardtime")
require("leader")
require("merge_tool")
require("miscellaneous")
require("neoformat")
require("nerdtree")
require("setup_obsidian")
--require("which-key")
