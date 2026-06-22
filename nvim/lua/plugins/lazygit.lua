-- Git TUI 連携: kdheepak/lazygit.nvim
return {
  "kdheepak/lazygit.nvim",
  -- 必要な依存プラグイン
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  -- コマンド実行時に遅延読み込み
  cmd = {
    "LazyGit",
    "LazyGitConfig",
    "LazyGitCurrentFile",
    "LazyGitFilter",
    "LazyGitFilterCurrentFile",
  },
  keys = {
    -- <leader>gg で lazygit を起動
    { "<leader>gg", "<cmd>LazyGit<cr>", desc = "LazyGit を起動" },
  },
}
