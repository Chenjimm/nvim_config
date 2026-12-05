return
{
    "mbbill/undotree",
    opts = {},
    config = function ()
        vim.keymap.set('n', '<leader>udo', vim.cmd.UndotreeToggle)
    end
}
