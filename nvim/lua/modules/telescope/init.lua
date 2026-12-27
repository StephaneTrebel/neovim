local M = {}

M.plugins = {
    'https://github.com/nvim-lua/plenary.nvim',
    'https://github.com/nvim-telescope/telescope.nvim',
}

function M.setup()
    local telescope = require('telescope')
    telescope.setup({})

    local builtin = require('telescope.builtin')
    vim.keymap.set('n', '<leader>f', builtin.find_files, { desc = 'Telescope: Find files' })
    vim.keymap.set('n', '<leader>/', builtin.live_grep, { desc = 'Telescope: Live grep' })
    vim.keymap.set('n', '<leader><leader>', builtin.buffers, { desc = 'Telescope: Buffers' })
end

return M
