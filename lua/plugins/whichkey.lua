return {
  "folke/which-key.nvim",
  event = "VimEnter",
  config = function()
    local which_key = require("which-key")

    which_key.setup({
      spec = {
        { "<leader>/", group = "Comments" },

        { "<leader>c", group = "Code" },
        { "<leader>d", group = "Debug" },
        { "<leader>e", group = "Explorer" },
        { "<leader>f", group = "Find" },
        { "<leader>g", group = "Git" },
        { "<leader>J", group = "Java" },
        { "<leader>w", group = "Window" },
      },
    })
  end,
}
