-- 取消搜索高亮
vim.keymap.set('n', '<leader><CR>', ':nohlsearch<CR>')

-- 分屏
vim.keymap.set('n', 'sl', ':set splitright<CR>:vsplit<CR>', {desc = '左分屏'})
vim.keymap.set('n', 'sh', ':set nosplitright<CR>:vsplit<CR>', {desc = '右分屏'})
vim.keymap.set('n', 'sj', ':set splitbelow<CR>:split<CR>', {desc = '下分屏'})
vim.keymap.set('n', 'sk', ':set nosplitbelow<CR>:split<CR>', {desc = '上分屏'})

-- 分屏移动光标
vim.keymap.set('n', '<leader>l', '<C-w>l')
vim.keymap.set('n', '<leader>k', '<C-w>k')
vim.keymap.set('n', '<leader>j', '<C-w>j')
vim.keymap.set('n', '<leader>h', '<C-w>h')

-- 更改分屏大小
vim.keymap.set('n', '<up>', ':res +5<CR>')
vim.keymap.set('n', '<down>', ':res -5<CR>')
vim.keymap.set('n', '<left>', ':vertical resize-5<CR>')
vim.keymap.set('n', '<right>', ':vertical resize+5<CR>')

-- 标签
vim.keymap.set('n', 'ta', ':tabe<CR>')
vim.keymap.set('n', 'th', ':-tabnext<CR>')
vim.keymap.set('n', 'tl', ':+tabnext<CR>')

-- 资源管理器
vim.keymap.set('n', '<leader>e', ':Ex<CR>:set relativenumber<CR>')

-- cd
vim.keymap.set('n', 'cd', ':cd %:p:h<CR>')

-- yank
vim.keymap.set('n', 'Y', '^y$')

vim.keymap.set('n', 'K', ":call CocAction('doHover')<CR>")
vim.keymap.set('n', '<leader>rn', '<Plug>(coc-rename)', { noremap = true, silent = true })
vim.keymap.set('n', 'gd', '<Plug>(coc-definition)', { noremap = true, silent = true })

vim.keymap.set('i', '<C-n>', function()
  if vim.fn['coc#pum#visible']() == 1 then
    return vim.fn['coc#pum#next'](1)
  elseif vim.fn['coc#refresh'] then
    return vim.fn['coc#refresh']()
  else
    return '<C-n>'
  end
end, { expr = true, silent = true })

vim.keymap.set('i', '<C-p>', function()
  if vim.fn['coc#pum#visible']() == 1 then
    return vim.fn['coc#pum#prev'](1)
  else
    return '<C-p>'
  end
end, { expr = true, silent = true })

-- terminal
vim.api.nvim_set_keymap('t', '<Esc>', '<C-\\><C-n>', {noremap = true})
vim.keymap.set('n', '<leader>tm', ':ToggleTerm<CR>')

-- undotree
vim.keymap.set('n', '<leader>ut', ':UndotreeToggle<CR>')
