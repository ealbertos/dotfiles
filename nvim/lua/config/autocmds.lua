-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
--
--

-- Prompt to reload buffers when files change on disk
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
  command = "checktime",
})

-- Trim trailing whitespace on save (including "empty" lines that only have spaces/tabs).
vim.api.nvim_create_autocmd("BufWritePre", {
  group = vim.api.nvim_create_augroup("trim_trailing_whitespace", { clear = true }),
  callback = function(event)
    local ft = vim.bo[event.buf].filetype
    if ft == "markdown" or ft == "markdown.mdx" then
      return
    end
    if vim.bo[event.buf].modifiable == false then
      return
    end
    local pos = vim.fn.getpos(".")
    vim.api.nvim_buf_call(event.buf, function()
      vim.cmd([[silent! keeppatterns %s/\s\+$//e]])
    end)
    vim.fn.setpos(".", pos)
  end,
})

-- Set filetype for Handlebars files
vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  pattern = { "*.hbs", "*.handlebars" },
  callback = function()
    vim.bo.filetype = "handlebars"
  end,
})

-- -- Rails-specific settings
-- vim.api.nvim_create_autocmd("FileType", {
--   pattern = { "ruby", "eruby" },
--   callback = function()
--     vim.opt_local.shiftwidth = 2
--     vim.opt_local.tabstop = 2
--   end,
-- })

-- Handlebars settings
vim.api.nvim_create_autocmd("FileType", {
  pattern = "handlebars",
  callback = function()
    -- Prevent LazyVim format-on-save from using the HTML LSP formatter,
    -- which collapses Ember/Handlebars indentation.
    vim.b.autoformat = false
    vim.opt_local.shiftwidth = 2
    vim.opt_local.tabstop = 2
    vim.opt_local.commentstring = "{{!-- %s --}}"
  end,
})
