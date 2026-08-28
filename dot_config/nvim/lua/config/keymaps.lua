-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
--
vim.keymap.set("t", "qq", [[<C-\><C-n>]], {
  desc = "Exit terminal mode",
})

vim.keymap.set("n", "<leader>t2", function()
  vim.cmd("botright 60vnew")
  vim.cmd("terminal")

  vim.cmd("belowright new")
  vim.cmd("terminal")

  vim.cmd("startinsert")
end, {
  desc = "Two Terminals on Right",
})
