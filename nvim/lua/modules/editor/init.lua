local M = {}

M.plugins = {
    'https://github.com/gioele/vim-autoswap',
}

function M.setup()
    -- Quit
    vim.keymap.set('n', '<LEADER>q', ':bw<CR>')
    -- Select everything
    vim.keymap.set('n', '<LEADER>v', 'V`]')
    -- Clear search highlight
    vim.keymap.set('n', '<LEADER>,', ':noh<CR>')
    -- Save current buffer
    vim.keymap.set('n', '<LEADER>w', ':w<CR>')
    -- Alternate between two buffers
    vim.keymap.set('n', '<LEADER>a', ':b#<CR>')
    -- Keep default register when pasting (send erased selection in black hole
    -- register)
    vim.keymap.set('v', '<LEADER>p', '"_dP')

    -- Move around windows
    vim.keymap.set('n', '<LEADER><Left>', '<C-w>h')
    vim.keymap.set('n', '<LEADER><Down>', '<C-w>j')
    vim.keymap.set('n', '<LEADER><Up>', '<C-w>k')
    vim.keymap.set('n', '<LEADER><Right>', '<C-w>l')

    -- Having longer updatetime (default is 4000 ms = 4 s) leads to noticeable
    -- delays and poor user experience.
    vim.g.updatetime=300

    -- Set completeopt to have a better completion experience
    -- :help completeopt
    -- menuone: popup even when there's only one match
    -- noinsert: Do not insert text until a selection is made
    -- noselect: Do not select, force to select one from the menu
    -- updatetime: set updatetime for CursorHold
    vim.opt.completeopt = {'menuone', 'noselect', 'noinsert'}

    -- shortness: avoid showing extra messages when using completion
    -- Don't pass messages to |ins-completion-menu|.
    vim.opt.shortmess = vim.opt.shortmess + { c = true}

    -- Security concerns and useless anyway
    vim.g.modelines=0

    -- Tab movement
    vim.keymap.set('n', '<F2>', ':tabp<CR>')
    vim.keymap.set('n', '<F3>', ':tabn<CR>')

    -- Indent setup
    vim.opt.tabstop=2
    vim.opt.softtabstop=2
    vim.opt.expandtab=true
    vim.opt.shiftwidth=2
    vim.opt.smarttab=true

    -- File search
    vim.opt.wildmenu=true
    vim.opt.wildmode="list:longest"
    vim.opt.wildignore:append({"node_modules/*"})

    -- Misc
    vim.opt.encoding="utf-8"
    vim.opt.scrolloff=3
    vim.opt.autoindent=true
    vim.opt.showmode=true
    vim.opt.showcmd=true
    vim.opt.hidden=true
    vim.opt.visualbell=true
    -- vim.opt.cursorline
    vim.opt.ttyfast=true
    vim.opt.ruler=true
    vim.opt.backspace={"indent","eol","start"}

    -- Undo info available across vim instances
    vim.opt.undofile=true

    vim.opt.backup=true
    vim.opt.backupdir=vim.fn.expand('~').."/.vim/backup"
    vim.opt.directory=vim.fn.expand('~').."/.vim/swap"
    vim.opt.undodir=vim.fn.expand('~').."/.vim/undo"
    vim.opt.writebackup=true
    vim.opt.backupcopy="yes"

    -- Activate autoswap tmux feature so that opening an already open file will
    -- automatically switch to the already opened vim instance in the relevant
    -- tmux window/panel
    vim.g.titlestring=""
    vim.g.autoswap_detect_tmux=1

    -- Automatically refresh buffer on external changes
    vim.opt.autoread=true
    -- Wait x milliseconds of inactivity to write the current buffer into a swap
    -- file, and to trigger CursorHold a event.
    vim.opt.updatetime=300
    vim.api.nvim_set_option('updatetime', 300)

    -- Default the unnamed (default) register to the '+' one which is the default
    -- X one. Other systems (Windows for sure) should not care if it's '+' or '*'
    -- anyway.
    -- But for this to work you might need vim-gtk or vim-gnome installed
    -- (see http://vim.wikia.com/wiki/Accessing_the_system_clipboard for more info)
    -- Windows WSL user should look into this link for cross-clipboard handling:
    -- https://github.com/Microsoft/WSL/issues/892#issuecomment-275873108
    vim.opt.clipboard="unnamedplus"

    -- Shorten delays
    vim.opt.timeoutlen=1000
    vim.opt.ttimeoutlen=10
end

return M
