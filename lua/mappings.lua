-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Diagnostic keymaps
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic [Q]uickfix list" })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- TIP: Disable arrow keys in normal mode
-- vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
-- vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
-- vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
-- vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
--
--  See `:help wincmd` for a list of all window commands
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

-- NOTE: Some terminals have colliding keymaps or are not able to send distinct keycodes
-- vim.keymap.set("n", "<C-S-h>", "<C-w>H", { desc = "Move window to the left" })
-- vim.keymap.set("n", "<C-S-l>", "<C-w>L", { desc = "Move window to the right" })
-- vim.keymap.set("n", "<C-S-j>", "<C-w>J", { desc = "Move window to the lower" })
-- vim.keymap.set("n", "<C-S-k>", "<C-w>K", { desc = "Move window to the upper" })

-- Delete without updating default register
vim.keymap.set("n", "<leader>d", '"_d', { remap = true, desc = "Delete to black hole register" })
vim.keymap.set("n", "<leader>D", '"_D', { remap = true, desc = "Delete line to black hole register" })

-- Change without updating default register
vim.keymap.set("n", "<leader>c", '"_c', { remap = true, desc = "Change to black hole register" })
vim.keymap.set("n", "<leader>C", '"_C', { remap = true, desc = "Change line to black hole register" })

-- Replace @ with default register
local function replace_with_register(type)
  local keys
  if type == "line" then
    keys = "`[V`]P"
  elseif type == "block" or type == "\22" then
    keys = vim.keycode("`[<C-v>`]P")
  else
    keys = "`[v`]P"
  end

  vim.cmd("normal! " .. keys)
end

_G.replace_with_register = replace_with_register

vim.keymap.set("n", "<leader>r", function()
  vim.go.operatorfunc = "v:lua.replace_with_register"
  return "g@"
end, { expr = true, desc = "Replace motion with default register" })

vim.keymap.set("x", "<leader>r", "P", { desc = "Replace selection with default register" })
