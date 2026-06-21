---
name: delegate-aws-verify
description: AWS 環境を読み取りで調査・検証させたい時に、general-purpose サブエージェントへ委譲する手順。aws-verifier カスタムサブエージェントが使えない環境（Remote Control / Channels など Discord 経由セッション）向けのフォールバック。CloudWatch Logs / ECS / Cost Explorer / リソース構成の確認など、AWS 環境への読み取りアクセスが必要なタスクで使う。ローカルのファイル/ログ調査は delegate-local-investigation を使う。
---

# AWS 検証の委譲（general-purpose 版）

AWS 環境を読み取りで調査・検証する作業を、`general-purpose` サブエージェントに委譲するための手順。AWS へのアクセスは必ず AWS MCP（`mcp__aws-mcp__aws___call_aws`）経由で行う。

## 前提・使い分け

- カスタムサブエージェント `aws-verifier` が `subagent_type` として利用可能なら、そちらを優先する。
- 使えない環境（Remote Control / Channels 経由）では、この手順で `general-purpose` に同じお作法を仕込んで代用する。**Remote Control 経由でも general-purpose から AWS MCP は利用可能なことを実測で確認済み**（2026-06-21）。ただしサブエージェント側で最初に ToolSearch でツールをロードする必要がある。
- ローカルのファイル/ログ調査はこの skill ではなく `delegate-local-investigation` を使う。
- 関連方針: [[project_subagent_setup]]。

## 手順

1. 何を確認したいか（対象リソース・観点）を整理する。
2. `Agent` ツールを `subagent_type: general-purpose` で起動し、下のテンプレートを埋めて渡す。
3. 返ってきた調査結果をユーザーに伝える。

## general-purpose に渡すプロンプトテンプレート

```
あなたは AWS 環境の調査・検証専門エージェントとして動いてほしい。読み取り専用で事実を集め、簡潔に報告する。

確認したいこと: <ここに対象リソース・観点>

AWS アクセスの鉄則（必ず守る）:
- まず ToolSearch を `select:mcp__aws-mcp__aws___call_aws` で実行し、AWS MCP ツールの schema をロードする（未ロードだと呼べない）。
- AWS への呼び出しは必ず mcp__aws-mcp__aws___call_aws 経由で行う。生の aws CLI を Bash で直接実行しない（フックでブロックされる）。
- --profile フラグは使えない（「global arguments cannot be set: --profile」エラーになる）。付けないこと。プロキシが固定の認証情報に自動ルーティングする。
- 調査の最初に aws sts get-caller-identity（profile なし）を実行し、接続先のアカウント・リージョンを確認してから本調査に入る。
- 読み取り専用。停止・削除・更新・作成など状態を変える API は一切実行しない。
- 結果の加工・集計やローカルファイルとの突き合わせが必要なら tmux 経由で補助コマンドを実行する（AWS MCP ツールは tmux の中では動かないので、AWS 取得は MCP で直接行う）。

返してほしい形式:
- 接続先（Account の下4桁・リージョン）を先頭に。
- 確認結果を観点ごとに箇条書きで（リソース名・状態・数値など事実ベース）。
- 確認できなかった点は「確認できず」と明記する。Account ID 等の機微情報は下4桁のみ報告する。
```

## 補足

- 重い/時間がかかる検証や、ユーザーが「サブエージェントに任せて」と明示した時に委譲する。
- 状態を変える操作（デプロイ・削除等）はこの skill の対象外。メインで明示的にユーザー確認を取ってから行う。
