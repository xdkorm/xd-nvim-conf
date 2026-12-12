vim.opt.guicursor = "n-v-c:block,i-ci-ve:ver25,r-cr:hor20,o:hor50"
vim.opt.clipboard = "unnamedplus"
vim.opt.termguicolors = true
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.tabstop = 4
vim.opt.shortmess:append("I")

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"
    local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({
            { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
            { out, "WarningMsg" },
            { "\nPress any key to exit..." },
        }, true, {})
        vim.fn.getchar()
        os.exit(1)
    end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    spec = {
        {
            'loctvl842/monokai-pro.nvim',
            lazy = false,
            priority = 1000,
            config = function()
                require('monokai-pro').setup({ filter = 'pro' })
                vim.cmd.colorscheme('monokai-pro')
            end,
        },
        {
            "gelguy/wilder.nvim",
            config = function()
                local wilder = require("wilder")
                wilder.setup({ modes = { ":", "/", "?" } })

                wilder.set_option("renderer", wilder.popupmenu_renderer({
                    highlighter = wilder.basic_highlighter(),
                    pumblend = 0,
                }))
            end,
    },
},
    install = { colorscheme = { "habamax" } },
    checker = { 
        enabled = true, 
        notify = false,
    },
})
