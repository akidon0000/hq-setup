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
   | 1 | Mac のパスワードをキーチェーンに保存 | Mac のパスワード（最初の 1 回だけ） |
   | 2 | Bitwarden の `ai-reader` のアクセストークンをキーチェーンに保存 | パスワードアプリ（iCloud で同期）からコピーして貼り付け（最初の 1 回だけ。使わないなら空のまま Enter） |
   | 3 | アカウント名を `akidon-<機種>-<チップ>-<メモリ>-<ストレージ>` に変更（ホームは `/Users/akidon` のまま） | なし |
   | 4 | Homebrew と GitHub CLI のインストール | なし |
   | 5 | GitHub にログイン | 表示されたコードをブラウザに入力 |
   | 6 | Claude Code のインストールとログイン | ブラウザで承認 |
   | 7 | 非公開リポジトリ hq の clone | なし |
   | 8 | Claude が起動し、[hq の手順](https://github.com/akidon0000/hq/blob/main/Docs/handbook/setup.md#claude-がやること)（非公開）を最後まで進める | 頼まれたときだけ |

止まったら、2 の 1 行をもう一度実行する。

## ライセンス

[Apache License 2.0](LICENSE)。Copyright 2026 akidon0000
