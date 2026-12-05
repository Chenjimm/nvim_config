-- 缩进设置
vim.opt.expandtab = false
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.softtabstop = 4

-- 行号
vim.opt.number = true
vim.opt.relativenumber = true

-- 光标行高亮
vim.opt.cursorline = true

-- 搜索大小写设置
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- 折叠代码
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99

-- 剪切设置
vim.opt.clipboard = "unnamedplus"

-- Python 保持 tab 缩进，禁用 ftplugin 的 expandtab
vim.g.python_recommended_style = 0
vim.api.nvim_create_autocmd("FileType", {
    pattern = "python",
    callback = function()
        vim.opt_local.expandtab = false
        vim.opt_local.tabstop = 4
        vim.opt_local.shiftwidth = 4
        vim.opt_local.softtabstop = 4
    end,
})

vim.o.exrc = true

