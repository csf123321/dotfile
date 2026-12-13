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

-- adept vscode

if vim.g.vscode then
  local vscode = require("vscode")

  vim.keymap.set("n", "<leader>e", function()
    vscode.call("workbench.files.action.focusFilesExplorer")
  end, { desc = "Focus VSCode Explorer" })

  vim.keymap.set("n", "za", function()
    vscode.call("editor.toggleFold")
  end)
  vim.keymap.set("n", "zc", function()
    vscode.call("editor.fold")
  end)
  vim.keymap.set("n", "zo", function()
    vscode.call("editor.unfold")
  end)
  vim.keymap.set("n", "zC", function()
    vscode.call("editor.foldRecursively")
  end)
  vim.keymap.set("n", "zO", function()
    vscode.call("editor.unfoldRecursively")
  end)
  vim.keymap.set("n", "zM", function()
    vscode.call("editor.foldAll")
  end)
  vim.keymap.set("n", "zR", function()
    vscode.call("editor.unfoldAll")
  end)

  local function move(dir)
    return function()
      if vim.v.count == 0 then
        vscode.action("cursorMove", { args = { to = dir, by = "wrappedLine", value = 1 } })
      else
        vim.cmd("normal! " .. vim.v.count .. (dir == "down" and "j" or "k"))
      end
    end
  end
  vim.keymap.set("n", "j", move("down"))
  vim.keymap.set("n", "k", move("up"))
end
