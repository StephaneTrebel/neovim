local M = {}

M.plugins = {
    'https://github.com/terryma/vim-expand-region',
    'https://github.com/tpope/vim-surround',
    'https://github.com/tpope/vim-abolish',
    'https://github.com/easymotion/vim-easymotion',
    'https://github.com/Shougo/vimproc.vim',
    'https://github.com/mattn/emmet-vim',
    'https://github.com/vim-scripts/VisIncr',
}

function M.setup()
    -- Sane search
    vim.keymap.set('n', '/', '/\\v')
    vim.keymap.set('v', '/', '/\\v')
    vim.opt.ignorecase=true
    vim.opt.smartcase=true
    vim.opt.gdefault=true
    vim.opt.incsearch=true
    vim.opt.showmatch=true
    vim.opt.hlsearch=true

    -- Easymotion configuration
    vim.g.EasyMotion_do_mapping = 0 -- Disable default mappings
    -- Jump to anywhere you want with minimal keystrokes, with just one key binding.
    -- `s{char}{label}`
    -- nmap s <Plug>(easymotion-overwin-f)
    -- or
    -- `s{char}{char}{label}`
    -- Need one more keystroke, but on average, it may be more comfortable.
    vim.keymap.set('n', 's', '<Plug>(easymotion-overwin-f2)')
    -- Turn on case insensitive feature
    vim.g.EasyMotion_smartcase = 1

    -- ripgrep support
    if vim.fn.executable("rg") == 1 then
      vim.opt.grepprg="rg --vimgrep --smart-case --hidden"
      vim.opt.grepformat="%f:%l:%c:%m"
    end

    -- Nvim only: create a dynamic split to view RegEx in real time
    vim.opt.inccommand="nosplit"

    -- vim-emmet configuration
    vim.g.user_emmet_leader_key='<Tab>'

    vim.cmd("iabbrev imgr img.r-stretch<TAB>,")
    vim.cmd("iabbrev slicomm /*<CR>TBD<CR>*/")
end

return M
