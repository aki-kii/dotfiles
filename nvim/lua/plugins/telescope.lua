-- あいまい検索: nvim-telescope/telescope.nvim
return {
  "nvim-telescope/telescope.nvim",
  -- 必要な依存プラグイン
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  cmd = "Telescope",
  keys = {
    -- ファイル検索
    { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "ファイル検索" },
    -- 文字列の全文検索（grep）
    { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "全文検索 (grep)" },
    -- バッファ一覧
    { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "バッファ一覧" },
    -- ヘルプ検索
    { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "ヘルプ検索" },
  },
  opts = {},
}
