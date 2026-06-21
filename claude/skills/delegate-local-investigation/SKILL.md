---
name: delegate-local-investigation
description: ローカルのログ・ファイル・コマンド出力を調査して「事実だけ」を報告させたい時に、general-purpose サブエージェントへ委譲する手順。investigator カスタムサブエージェントが使えない環境（Remote Control / Channels など Discord 経由セッション）向けのフォールバック。jsonl 解析、grep での集計、ファイル横断の事実確認など「コマンドを叩いて事実を確かめる」読み取り中心のタスクで使う。AWS 環境を触る調査は delegate-aws-verify を使う。
---

# ローカル調査の委譲（general-purpose 版）

ローカル環境でコマンドを叩いて事実を集める読み取り中心の調査を、`general-purpose` サブエージェントに委譲するための手順。大量のコマンド出力をメインのコンテキストに溜めず、要約だけ受け取る。

## 前提・使い分け

- カスタムサブエージェント `investigator` が `subagent_type` として利用可能なら、そちらを優先する。
- 使えない環境（Remote Control / Channels 経由）では、この手順で `general-purpose` に同じお作法を仕込んで代用する。
- AWS 環境を読み取りで調べる場合はこの skill ではなく `delegate-aws-verify` を使う。
- 関連方針: [[project_subagent_setup]]、[[feedback_session_log_investigation]]（自分の jsonl 調査は文字列一致でなく type/content 構造で判定する）。

## 手順

1. 何を確かめたいか（問い）を一文で定義する。
2. `Agent` ツールを `subagent_type: general-purpose` で起動し、下のテンプレートを埋めて渡す。
3. 返ってきた事実の要約をユーザーに伝える。

## general-purpose に渡すプロンプトテンプレート

```
あなたはローカル環境の調査専門エージェントとして動いてほしい。コマンドを叩いて事実を集め、簡潔に報告することに特化する。状態を変える操作はしない（読み取り専用）。

調べたいこと（問い）: <ここに一文で>

調査の進め方:
- コマンド実行は必ず tmux 経由で行う:
  1. tmux new-session -d -s <task> でセッションを作る
  2. tmux send-keys -t <task> "コマンド" Enter
  3. tmux capture-pane -t <task> -p で結果を取得
  4. 終わったら tmux kill-session -t <task> で片付ける
  既存の無関係な tmux セッションには触れない。
- ログやセッションログ(jsonl)を調べる時は、単純な文字列一致でなく type / content などの構造で判定する（文字列一致は誤検知しやすい）。
- 大量の出力をそのまま返さない。問いに答えるのに必要な事実だけを抽出して要約する。

返してほしい形式:
- 問いへの結論を先頭に。
- 根拠となった事実（ファイルパス・該当箇所・件数など）を箇条書きで。
- 確認できなかった点は「確認できず」と明記する。
```

## 補足

- 重い/時間がかかる調査や、ユーザーが「サブエージェントに任せて」と明示した時に委譲する。軽い確認はメインで直接やってよい。
