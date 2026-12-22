return {
  "folke/which-key.nvim",
  opts = {
    preset = "classic",
    spec = {
      -- Custom prefixes missing titles (LazyVim already names: b, c, d, f, g, gh, q, s, u, w, x, <tab>)
      { "<leader>a", group = "Copilot" },
      { "<leader>i", group = "Insert" },
      { "<leader>n", group = "NoNeckPain" },
      { "<leader>r", group = "Rails" },
      { "<leader>t", group = "Terminal" },
    },
  },
}
