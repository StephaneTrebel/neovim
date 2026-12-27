local M = {}

M.plugins = {
    'https://github.com/stevearc/conform.nvim',
}

function M.setup()
    local conform = require('conform')

    conform.setup({
        formatters_by_ft = {
            javascript = { 'prettier' },
            javascriptreact = { 'prettier' },
            typescript = { 'prettier' },
            typescriptreact = { 'prettier' },
            json = { 'prettier' },
            html = { 'prettier' },
            css = { 'prettier' },
            scss = { 'prettier' },
            yaml = { 'prettier' },
            lua = { 'lua-format' },
            rust = { 'rustfmt' },
        },
        default_format_opts = { lsp_format = 'never' },
    })

    local function format()
        conform.format()
    end

    vim.keymap.set({ 'n', 'x' }, '<leader>b', format, { desc = 'Format with Conform' })
    vim.api.nvim_create_user_command('Format', format, { desc = 'Format buffer with Conform' })
end

return M
