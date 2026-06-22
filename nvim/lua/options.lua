-- 基本オプション設定
local opt = vim.opt

-- 行番号
opt.number = true -- 行番号を表示
opt.relativenumber = true -- 現在行からの相対行番号

-- インデント
opt.expandtab = true -- タブをスペースに変換
opt.tabstop = 2 -- タブ幅
opt.shiftwidth = 2 -- 自動インデント幅
opt.smartindent = true -- 賢い自動インデント
opt.autoindent = true -- 改行時に前行のインデントを継承

-- 検索
opt.ignorecase = true -- 検索時に大文字小文字を無視
opt.smartcase = true -- 大文字が含まれる場合は区別する
opt.incsearch = true -- インクリメンタル検索
opt.hlsearch = true -- 検索結果をハイライト

-- 表示
opt.termguicolors = true -- 24bit カラーを有効化
opt.cursorline = true -- カーソル行をハイライト
opt.signcolumn = "yes" -- サインカラムを常に表示（表示ズレ防止）
 -- 長い行を折り返さない
opt.scrolloff = 8 -- 上下方向のスクロール余白
opt.sidescrolloff = 8 -- 左右方向のスクロール余白
opt.showmode = false -- モード表示を無効（lualine で表示するため）

-- ウィンドウ分割
opt.splitright = true -- 縦分割は右に開く
opt.splitbelow = true -- 横分割は下に開く

-- 編集・操作
opt.mouse = "a" -- マウス操作を有効化
opt.clipboard = "unnamedplus" -- システムクリップボードと連携
opt.undofile = true -- アンドゥ履歴をファイルに永続化
opt.swapfile = false -- スワップファイルを作らない

-- パフォーマンス・操作感
opt.updatetime = 250 -- 更新間隔（CursorHold 等の反応速度）
opt.timeoutlen = 500 -- マッピング待機時間（リーダーキー連打の猶予）
