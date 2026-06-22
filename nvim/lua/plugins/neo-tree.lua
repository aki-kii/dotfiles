-- ファイラ: nvim-neo-tree/neo-tree.nvim
return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  -- 必要な依存プラグイン
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    "nvim-tree/nvim-web-devicons",
  },
  -- キーマップ実行時に遅延読み込み
  cmd = "Neotree",
  keys = {
    -- <leader>e でファイラをトグル
    { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Neo-tree トグル" },
  },
  opts = {},
}
