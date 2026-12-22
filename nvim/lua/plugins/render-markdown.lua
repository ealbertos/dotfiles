return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.icons" },
    ft = { "markdown", "markdown.mdx" },
    ---@module "render-markdown"
    ---@type render.md.UserConfig
    opts = {
      -- Show raw markdown on the cursor line; render everywhere else
      anti_conceal = {
        enabled = true,
      },
    },
    keys = {
      {
        "<leader>um",
        "<cmd>RenderMarkdown toggle<cr>",
        desc = "Toggle Markdown Render",
      },
    },
  },
}
