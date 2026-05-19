--Escape with 'jk'
vim.keymap.set('i', 'jk', '<Esc>', { noremap = true, silent = true})

-- Buffers
vim.keymap.set('n', '<Tab>', ':bnext<CR>', opts)
vim.keymap.set('n', '<S-Tab>', ':bprevious<CR>', opts)
vim.keymap.set('n', '<leader>x', ':bdelete<CR>', opts) -- close buffer
vim.keymap.set('n', '<leader>b', '<cmd> enew <CR>', opts) -- new buffer

--Terminal
vim.keymap.set('n', '<leader>t', function()
vim.cmd('belowright split')
vim.cmd('resize 15')
vim.cmd('terminal')
vim.cmd('startinsert')
end, { silent = true })
-- Exit terminal mode with Esc
vim.keymap.set('t', 'jk', [[<C-\><C-n>]], { silent = true })

--telescope keybinds
--local builtin = require('telescope.builtin')
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })

--lsp
vim.lsp.enable("clangd")
vim.keymap.set('n', 'K', vim.lsp.buf.hover, {})
vim.keymap.set('n', 'gd', vim.lsp.buf.definition, {})
vim.keymap.set({'n', 'v'}, '<leader>ca', vim.lsp.buf.code_action, {})

--neotree
vim.keymap.set('n', '<C-n>', ':Neotree filesystem toggle left<CR>', { silent = true })
vim.keymap.set('n', '<C-h>', ':Neotree filesystem focus left<CR>', { silent = true })

--none ls
vim.keymap.set("n", "<leader>gf", vim.lsp.buf.format, {})

--Aerial
require("aerial").setup({
  -- optionally use on_attach to set keymaps when aerial has attached to a buffer
  on_attach = function(bufnr)
    -- Jump forwards/backwards with '{' and '}'
    vim.keymap.set("n", "{", "<cmd>AerialPrev<CR>", { buffer = bufnr })
    vim.keymap.set("n", "}", "<cmd>AerialNext<CR>", { buffer = bufnr })
  end,
})
-- You probably also want to set a keymap to toggle aerial
vim.keymap.set("n", "<C-m>", "<cmd>AerialToggle!<CR>")
vim.keymap.set("n", "<C-j>", "<cmd>AerialOpen<CR>")
