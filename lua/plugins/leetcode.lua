return {
  {
    "kawre/leetcode.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-telescope/telescope.nvim",
    },
    opts = {
      arg = "leetcode.nvim",
      lang = "python3",
      picker = {
        provider = "telescope",
      },
      plugins = {
        non_standalone = true,
      },
    },
  },
}
