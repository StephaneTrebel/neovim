local M = {}

M.plugins = {
    { src = 'https://github.com/obsidian-nvim/obsidian.nvim', name = 'obsidian-community.nvim' },
}

function M.setup()
    vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('ObsidianCompletion', { clear = true }),
        callback = function(ev)
            local client = vim.lsp.get_client_by_id(ev.data.client_id)
            if client and client.name == 'obsidian-ls' then
                vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
            end
        end,
    })

    require('obsidian').setup({
        legacy_commands = false,
        workspaces = {
            { name = 'perso', path = '~/Dropbox/obsidian/perso' },
            { name = 'vibe-coding', path = '~/projets/perso/budgeteen' },
            { name = 'les-aventures-de-michel', path = '~/projets/perso/les-aventures-de-michel/les-aventures-de-michel-obsidian' },
            { name = 'gt-software', path = '~/obsidian/GT Software' },
        },
        picker = { name = 'telescope.nvim' },
        daily_notes = {
            folder = 'dailies',
            default_tags = { 'daily-notes' },
        },
        -- The fork opens URLs/files itself with vim.ui.open.
        -- Its UI can check conceallevel before the note enter callback runs.
        ui = { ignore_conceal_warn = true },
        callbacks = {
            enter_note = function()
                if vim.w.obsidian_previous_conceallevel == nil then
                    vim.w.obsidian_previous_conceallevel = vim.wo.conceallevel
                end
                vim.wo.conceallevel = 2
            end,
            leave_note = function()
                if vim.w.obsidian_previous_conceallevel ~= nil then
                    vim.wo.conceallevel = vim.w.obsidian_previous_conceallevel
                    vim.w.obsidian_previous_conceallevel = nil
                end
            end,
        },
    })
end

return M
