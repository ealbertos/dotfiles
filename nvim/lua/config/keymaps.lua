-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Alternative file finder (leader+p)
vim.keymap.set("n", "<leader>p", function()
  require("telescope.builtin").find_files({
    hidden = true,
  })
end, { desc = "Find Files (Project)" })

-- LSP status: <leader>cl or :LspInfo (Neovim 0.12 has no built-in :LspInfo)
-- Grep (separate from LSP gr / gd, which Telescope extra maps to Telescope LSP pickers)
vim.keymap.set("n", "<leader>sg", function()
  require("telescope.builtin").grep_string()
end, { desc = "Grep word under cursor" })

vim.keymap.set("n", "<leader>sf", function()
  local word = vim.fn.expand("<cword>")
  require("telescope.builtin").live_grep({ default_text = word })
end, { desc = "Live grep word under cursor" })

-- Open a new tab with a terminal
vim.keymap.set("n", "<leader>tt", function()
  vim.cmd("tabnew")
  vim.cmd("term")
end, { desc = "Nueva tab con terminal" })

-- Copy file path to clipboard
vim.keymap.set("n", "<leader>cp", function()
  local full_path = vim.fn.expand("%:p")
  local cwd = vim.fn.getcwd()
  local relative = string.gsub(full_path, "^" .. vim.pesc(cwd .. "/"), "")
  vim.fn.setreg("+", relative)
  print("📋 Copied relative path: " .. relative)
end, { desc = "Copy relative file path to clipboard" })

-- Center after navigation with count
vim.keymap.set("n", "j", function()
  return vim.v.count > 0 and "jzz" or "j"
end, { expr = true, noremap = true })
vim.keymap.set("n", "k", function()
  return vim.v.count > 0 and "kzz" or "k"
end, { expr = true, noremap = true })

-- Center after search navigation (with more reliable centering)
vim.keymap.set("n", "n", function()
  vim.cmd("normal! nzzzv")
  vim.cmd("redraw")
end, { noremap = true, desc = "Next search result (centered)" })

vim.keymap.set("n", "N", function()
  vim.cmd("normal! Nzzzv")
  vim.cmd("redraw")
end, { noremap = true, desc = "Previous search result (centered)" })

vim.keymap.set("n", "*", function()
  vim.cmd("normal! *zzzv")
  vim.cmd("redraw")
end, { noremap = true, desc = "Search word under cursor forward (centered)" })

vim.keymap.set("n", "#", function()
  vim.cmd("normal! #zzzv")
  vim.cmd("redraw")
end, { noremap = true, desc = "Search word under cursor backward (centered)" })

-- Center after pressing Enter in search mode
vim.keymap.set("c", "<CR>", function()
  local cmdtype = vim.fn.getcmdtype()
  if cmdtype == "/" or cmdtype == "?" then
    return "<CR>zzzv"
  else
    return "<CR>"
  end
end, { expr = true, noremap = true, desc = "Center after search" })

-- Insert helpers for notes
vim.keymap.set("n", "<leader>id", function()
  vim.api.nvim_put({ "### " .. os.date("%Y-%m-%d") }, "l", true, true)
end, { desc = "Insert today's date as h3 (ISO)" })

vim.keymap.set("n", "<leader>it", function()
  local tomorrow = os.date("%Y-%m-%d", os.time() + 86400)
  vim.api.nvim_put({ "### " .. tomorrow }, "l", true, true)
end, { desc = "Insert tomorrow's date as h3 (ISO)" })

vim.keymap.set("n", "<leader>iy", function()
  local yesterday = os.date("%Y-%m-%d", os.time() - 24 * 60 * 60)
  vim.api.nvim_put({ "### " .. yesterday }, "l", true, true)
end, { desc = "Insert yesterday's date as h3 (ISO)" })

vim.keymap.set("n", "<leader>ic", function()
  vim.api.nvim_put({ "- [ ] " }, "c", true, true)
  vim.cmd("startinsert!")
end, { desc = "Insert checkbox" })

vim.keymap.set("n", "<leader>ip", function()
  local text = vim.fn.getreg("+")
  if text == "" then
    text = vim.fn.getreg("*")
  end
  if text == "" then
    vim.notify("Clipboard is empty", vim.log.levels.WARN)
    return
  end
  local lines = vim.split(text:gsub("\r\n", "\n"):gsub("\r", "\n"), "\n", { plain = true })
  local block = { "```" }
  vim.list_extend(block, lines)
  table.insert(block, "```")
  vim.api.nvim_put(block, "l", true, true)
end, { desc = "Insert clipboard as fenced code block" })

-- Theme switchers
vim.keymap.set("n", "<leader>uC", "<cmd>Telescope colorscheme<cr>", { desc = "Colorscheme picker" })

vim.keymap.set("n", "<leader>ut", function()
  local current = vim.g.colors_name or ""
  local next_theme = current:find("latte") and "catppuccin-mocha" or "catppuccin-latte"
  vim.cmd("colorscheme " .. next_theme)
  print("🎨 Theme: " .. next_theme)
end, { desc = "Toggle light/dark theme" })

-- Fast vertical navigation
vim.keymap.set("n", "<C-j>", "10j", { noremap = true, silent = true })
vim.keymap.set("n", "<C-k>", "10k", { noremap = true, silent = true })
