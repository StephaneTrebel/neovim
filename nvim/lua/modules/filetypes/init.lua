local M = {}

M.plugins = {
    'https://github.com/leafgarland/typescript-vim',
    'https://github.com/pangloss/vim-javascript',
    'https://github.com/othree/jsdoc-syntax.vim',
    'https://github.com/iamcco/markdown-preview.nvim',
}

function M.setup()
    -- Markdown support
    -- Treat *.md files as markdown syntax (default is modula2)
    vim.g.markdown_fenced_languages = {'html', 'javascript', 'bash=sh'}

    -- Remove wrapping for markdown (markdown interperters do it automatically for
    -- display anyway
    vim.api.nvim_create_autocmd({"FileType"}, {
        pattern = "*markdown*",
        callback = function () vim.b.tw="0" end
    })

    vim.api.nvim_create_autocmd({"BufNewFile","BufFilePre","BufRead"}, {
        pattern = "*.dockerfile",
        callback = function () vim.opt.filetype="dockerfile" end
    })

    vim.api.nvim_create_autocmd({"BufNewFile","BufFilePre","BufRead"}, {
        pattern = "*.bashrc",
        callback = function () vim.opt.filetype="sh" end
    })

    vim.api.nvim_create_autocmd({"BufNewFile","BufFilePre","BufRead"}, {
        pattern = "*.env*",
        callback = function () vim.opt.filetype="sh" end
    })
end

return M
