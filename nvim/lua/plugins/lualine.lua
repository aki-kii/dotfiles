-- ステータスライン: nvim-lualine/lualine.nvim
return {
  "nvim-lualine/lualine.nvim",
  -- 必要な依存プラグイン（アイコン表示用）
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  event = "VeryLazy",
  -- opts を渡すと lazy.nvim が require("lualine").setup(opts) を実行
  opts = {},
}
