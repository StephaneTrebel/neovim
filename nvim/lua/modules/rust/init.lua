local M = {}

function M.setup()
    -- Explain Rust errors
    vim.api.nvim_create_autocmd({"FileType"}, {
        pattern = "rust",
        callback = function () vim.keymap.set('n', '<LEADER>e', ":call CocCommand('rust-analyzer.explainError')<CR>") end
    })
end

return M
