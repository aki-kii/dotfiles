-- Git 差分表示・部分ステージ: lewis6991/gitsigns.nvim
return {
  "lewis6991/gitsigns.nvim",
  -- バッファ読み込み時に遅延読み込み
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    -- バッファごとにキーマップを設定
    on_attach = function(bufnr)
      local gs = require("gitsigns")

      -- キーマップ設定用のヘルパー
      local function map(mode, lhs, rhs, desc)
        vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
      end

      -- hunk 間の移動（] で次、[ で前）
      map("n", "]c", function()
        if vim.wo.diff then
          vim.cmd.normal({ "]c", bang = true })
        else
          gs.nav_hunk("next")
        end
      end, "次の hunk へ移動")

      map("n", "[c", function()
        if vim.wo.diff then
          vim.cmd.normal({ "[c", bang = true })
        else
          gs.nav_hunk("prev")
        end
      end, "前の hunk へ移動")

      -- hunk / バッファ単位のステージ・リセット
      map("n", "<leader>hs", gs.stage_hunk, "hunk をステージ")
      map("n", "<leader>hr", gs.reset_hunk, "hunk をリセット")
      map("n", "<leader>hS", gs.stage_buffer, "バッファ全体をステージ")
      map("n", "<leader>hu", gs.undo_stage_hunk, "hunk のステージを取り消し")
      map("n", "<leader>hR", gs.reset_buffer, "バッファ全体をリセット")

      -- プレビュー・blame・差分
      map("n", "<leader>hp", gs.preview_hunk, "hunk をプレビュー")
      map("n", "<leader>hb", function()
        gs.blame_line({ full = true })
      end, "行の blame（詳細）")
      map("n", "<leader>tb", gs.toggle_current_line_blame, "現在行 blame をトグル")
      map("n", "<leader>hd", gs.diffthis, "このファイルの差分を表示")
    end,
  },
}
