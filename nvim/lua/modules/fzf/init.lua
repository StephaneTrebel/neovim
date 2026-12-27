local M = {}

M.plugins = {
    'https://github.com/nvim-telescope/telescope-fzf-native.nvim',
}

function M.before_pack()
    vim.api.nvim_create_autocmd('PackChanged', {
        group = vim.api.nvim_create_augroup('TelescopeFzfBuild', { clear = true }),
        callback = function(ev)
            local data = ev.data
            if data.spec.name ~= 'telescope-fzf-native.nvim' or data.kind == 'delete' then
                return
            end
            if vim.fn.executable('make') == 0 then
                return
            end
            local build = vim.system({ 'make' }, { cwd = data.path }):wait()
            if build.code ~= 0 then
                vim.schedule(function()
                    vim.notify('telescope-fzf-native build failed: ' .. vim.trim(build.stderr or ''), vim.log.levels.WARN)
                end)
            end
        end,
    })
end

function M.setup()
    -- Without Telescope or a compiled library, do not change the default sorter.
    local available, telescope = pcall(require, 'telescope')
    if available then
        pcall(telescope.load_extension, 'fzf')
    end
end

return M
