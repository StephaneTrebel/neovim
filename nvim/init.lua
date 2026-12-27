vim.g.mapleader = ' '

local modules = {
    'wesl',
    'coc',
    'editor',
    'git',
    'appearance',
    'filetypes',
    'editing',
    'conform',
    'rust',
    'telescope',
    'fzf',
    'obsidian',
}

local loaded, plugins = {}, {}
for _, name in ipairs(modules) do
    local module = require('modules.' .. name)
    loaded[#loaded + 1] = module
    vim.list_extend(plugins, module.plugins or {})
    if module.before_pack then
        module.before_pack()
    end
end

vim.pack.add(plugins)

for _, module in ipairs(loaded) do
    if module.setup then
        module.setup()
    end
end
