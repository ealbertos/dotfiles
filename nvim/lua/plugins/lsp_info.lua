return {
  "neovim/nvim-lspconfig",
  init = function()
    vim.api.nvim_create_user_command("LspInfo", function()
      if package.loaded["snacks.nvim"] and Snacks and Snacks.picker and Snacks.picker.lsp_config then
        Snacks.picker.lsp_config()
      else
        require("lazy").load({ plugins = { "snacks.nvim" } })
        if Snacks and Snacks.picker and Snacks.picker.lsp_config then
          Snacks.picker.lsp_config()
        else
          vim.print(vim.inspect(vim.lsp.get_clients({ bufnr = 0 })))
        end
      end
    end, { desc = "Show LSP clients attached to this buffer" })
  end,
}
