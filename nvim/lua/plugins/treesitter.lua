-- シンタックスハイライト: nvim-treesitter/nvim-treesitter
return {
  "nvim-treesitter/nvim-treesitter",
  -- 安定版 master ブランチを使用（main は API 破壊的変更があるため）
  branch = "master",
  -- パーサのインストール・更新を実行
  build = ":TSUpdate",
  event = { "BufReadPost", "BufNewFile" },
  config = function()
    require("nvim-treesitter.configs").setup({
      -- インストール対象のパーサ
      ensure_installed = {
        "lua",
        "vim",
        "vimdoc",
        "bash",
        "json",
        "yaml",
        "markdown",
        "typescript",
        "tsx",
      },
      -- 構文ハイライトを有効化
      highlight = { enable = true },
      -- インデントを有効化
      indent = { enable = true },
    })
  end,
}
