# hq-setup

**セットアップに使用するリポジトリ。**

## 手順

1. **macOS の初期設定を実施。**

   - **アカウント名:** `akidon`

2. **「ターミナル」で次の 1 行を実行する。**

   ```bash
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/akidon0000/hq-setup/main/setup.sh)"
   ```

3. **自動実行。** 上から順に進む。「人の操作」がある所だけ操作する。

   | 順 | 実施されること | 人の操作 |
   |---|---|---|
   | 1 | アカウント名を `akidon-<機種>-<チップ>-<メモリ>-<ストレージ>` に変更（ホームは `/Users/akidon` のまま） | Mac のパスワード |
   | 2 | Homebrew と GitHub CLI のインストール | なし |
   | 3 | GitHub にログイン | 表示されたコードをブラウザに入力 |
   | 4 | Claude Code のインストールとログイン | ブラウザで承認 |
   | 5 | 非公開リポジトリ hq の clone | なし |
   | 6 | Claude が起動し、ここから先を引き継ぐ | なし |
   | 7 | アプリとツールのインストール | パスワードのダイアログ |
   | 8 | SSH 鍵の作成と GitHub への登録 | なし |
   | 9 | dotfiles、スキル、MCP の設定 | なし |
   | 10 | macOS、Xcode、VS Code の設定（サーバー用の Mac では省く） | なし |
   | 11 | 常駐サービスの設定（サーバー用の Mac だけ） | ログインや許可 |
   | 12 | 残りの許可とサインインの案内、動作確認 | 案内された項目 |

止まったら、2 の 1 行をもう一度実行する。

## ライセンス

[Apache License 2.0](LICENSE)。Copyright 2026 akidon0000
