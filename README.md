# hq-public

**初回セットアップのみに使用。** 初期化した Mac を akidon0000 の環境に整える入口。人がログインまで行い、残りは Claude が進める。

## 手順

1. **macOS の初期設定をする。** Apple Account にサインインし、アカウント名を `akidon-<機種>-<チップ>-<メモリ>-<ストレージ>` にする（例: `akidon-macmini-m4-32gb-1tb`）。

2. **「ターミナル」で次の 1 行を実行する。**

   ```bash
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/akidon0000/hq-public/main/setup.sh)"
   ```

3. **Mac のパスワードを入れる。**

4. **ブラウザで GitHub にログインする。** 表示されたコードを入れる。

5. **ブラウザで Claude にログインする。**

6. **あとは Claude に任せる。** アプリ、git、SSH 鍵、macOS の設定、常駐サービスまで自動で進む。パスワードのダイアログ、ブラウザの承認、macOS の許可だけ、頼まれたら操作する。

止まったら、2 の 1 行をもう一度実行する。

## ライセンス

[Apache License 2.0](LICENSE)。Copyright 2026 akidon0000
