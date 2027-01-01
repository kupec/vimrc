local E = {}

-- Bootstrap lazy.nvim
local function bootstrap()
    local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
    if not (vim.uv or vim.loop).fs_stat(lazypath) then
        local lazyrepo = 'https://github.com/folke/lazy.nvim.git'
        local out = vim.fn.system {'git', 'clone', '--filter=blob:none', '--branch=stable', lazyrepo, lazypath}
        if vim.v.shell_error ~= 0 then
            error('Failed to clone lazy.nvim:\n' .. out)
        end
    end
    vim.opt.rtp:prepend(lazypath)
end

function E.init()
    E.prepare()
end

function E.install()
    E.prepare()

    -- `Lazy! sync` is blocking, the bang form is intended for headless/CI usage
    vim.cmd 'Lazy! sync'
    vim.cmd 'quitall'
end

function E.prepare()
    bootstrap()

    require('lazy').setup {
        -- LSP
        'mason-org/mason.nvim',
        'mason-org/mason-lspconfig.nvim',
        'neovim/nvim-lspconfig',

        -- sudo
        'lambdalisue/suda.vim',

        -- format
        'editorconfig/editorconfig-vim',
        {'prettier/vim-prettier', build = 'npm i -g prettier'},
        'frazrepo/vim-rainbow',

        -- format js
        'pangloss/vim-javascript',
        'maxmellon/vim-jsx-pretty',
        'leafgarland/typescript-vim',
        'ianks/vim-tsx',

        -- format go
        'fatih/vim-go',

        -- format python
        'vim-python/python-syntax',

        -- movement
        'easymotion/vim-easymotion',

        -- editing
        'mattn/emmet-vim',
        'tpope/vim-surround',
        'tpope/vim-abolish',
        'arthurxavierx/vim-caser',
        {'heavenshell/vim-jsdoc', build = 'make install'},

        -- autocomplete
        'wellle/tmux-complete.vim',
        {
            'hrsh7th/nvim-cmp',
            dependencies = {
                'hrsh7th/cmp-path',
                'hrsh7th/cmp-nvim-lsp',
                'hrsh7th/cmp-nvim-lua',
                'quangnguyen30192/cmp-nvim-ultisnips',
            },
        },

        -- search
        {'junegunn/fzf', build = ':call fzf#install()'},
        'junegunn/fzf.vim',
        {'nvim-telescope/telescope.nvim', dependencies = {'nvim-lua/plenary.nvim'}},
        {'nvim-telescope/telescope-fzf-native.nvim', build = 'make'},

        -- file manager
        'scrooloose/nerdtree',

        -- markdown preview
        {'shime/vim-livedown', build = 'sudo npm i -g livedown'},

        -- git plugin
        'tpope/vim-fugitive',
        {'airblade/vim-gitgutter', branch = 'main'},

        -- color scheme
        'Mofiqul/vscode.nvim',

        -- highlight
        'lfv89/vim-interestingwords',

        -- windows
        'wesQ3/vim-windowswap',

        -- snippets
        'SirVer/ultisnips',
        'honza/vim-snippets',
    }
end

return E
