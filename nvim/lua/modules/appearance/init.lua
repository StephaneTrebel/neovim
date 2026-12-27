local M = {}

M.plugins = {
    'https://github.com/preservim/vim-indent-guides',
    'https://github.com/vim-airline/vim-airline',
    'https://github.com/sphamba/smear-cursor.nvim',
    'https://github.com/ellisonleao/gruvbox.nvim',
}

function M.setup()
    vim.opt.termguicolors = true

    -- Activate smear_cursor
    require('smear_cursor').enabled = true

    -- Color scheme loaded after plugins
    -- Prepended with !silent to avoid showing errors when not installed
    vim.cmd('silent! colorscheme gruvbox')

    -- Give more space for displaying messages.
    vim.g.cmdheight=2

    -- Display line number relative to the current one
    vim.opt.relativenumber=true

    -- Long lines handling
    vim.opt.wrap=true
    vim.opt.textwidth=0
    vim.opt.formatoptions="qrn1"
    vim.opt.colorcolumn="85"

    -- Colorscheme
    vim.opt.background="dark" -- or light if you want light mode

    -- Display trailing spaces and other stuff
    vim.opt.listchars="tab:  ,trail:~,extends:>,precedes:<,nbsp:⎵"
    vim.opt.list=true

    -- Show Indentation visual guides by default (vim-indent-guides plugin)
    -- vim.g.indent_guides_enable_on_vim_startup=1
    -- vim.g.indent_guides_default_mapping=0
end

return M
