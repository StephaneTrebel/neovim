local M = {}

function M.before_pack()
    -- Local WESL syntax plugin; its parser and queries live in stdpath('data') .. '/site'.
    local wesl_path = vim.fn.expand('~/projets/perso/nvim-wesl-syntax')
    if vim.uv.fs_stat(wesl_path .. '/plugin/wesl.lua') then
        vim.opt.runtimepath:prepend(wesl_path)
    end
end

return M
