-- スムーズスクロール用プラグイン: karb94/neoscroll.nvim
return {
  "karb94/neoscroll.nvim",
  -- 表示開始後に遅延読み込み
  event = "VeryLazy",
  config = function()
    local neoscroll = require("neoscroll")

    -- 基本セットアップ（デフォルトのスムーズ挙動を有効化）
    neoscroll.setup({
      -- イージング関数（滑らかな加減速）
      easing = "quadratic",
      -- パフォーマンス重視のため重複入力時は処理スキップ
      performance_mode = false,
    })

    -- <C-u>/<C-d>/<C-b>/<C-f>/<C-y>/<C-e>/zz/zt/zb を滑らかに上書き
    local keymap = {
      ["<C-u>"] = function()
        neoscroll.ctrl_u({ duration = 250 })
      end,
      ["<C-d>"] = function()
        neoscroll.ctrl_d({ duration = 250 })
      end,
      ["<C-b>"] = function()
        neoscroll.ctrl_b({ duration = 450 })
      end,
      ["<C-f>"] = function()
        neoscroll.ctrl_f({ duration = 450 })
      end,
      ["<C-y>"] = function()
        neoscroll.scroll(-0.1, { move_cursor = false, duration = 100 })
      end,
      ["<C-e>"] = function()
        neoscroll.scroll(0.1, { move_cursor = false, duration = 100 })
      end,
      ["zt"] = function()
        neoscroll.zt({ half_win_duration = 250 })
      end,
      ["zz"] = function()
        neoscroll.zz({ half_win_duration = 250 })
      end,
      ["zb"] = function()
        neoscroll.zb({ half_win_duration = 250 })
      end,
    }

    local modes = { "n", "v", "x" }
    for key, func in pairs(keymap) do
      vim.keymap.set(modes, key, func)
    end
  end,
}
