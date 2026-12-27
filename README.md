# hq-public

**初回セットアップのみに使用。** 初期化した Mac を akidon0000 の環境に整える入口。人がログインまで行い、残りは Claude が進める。

## 手順

1. **macOS の初期設定をする。** アカウント名は `akidon` にする。Apple Account は、飛ばして後でサインインしてもよい。

2. **「ターミナル」で次の 1 行を実行する。**

   ```bash
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/akidon0000/hq-public/main/setup.sh)"
   ```

3. **Mac のパスワードを入れる。** アカウント名が `akidon-<機種>-<チップ>-<メモリ>-<ストレージ>` に自動で変わる（例: `akidon-macmini-m4-32gb-1tb`）。パスワードはそのまま。

4. **ブラウザで GitHub にログインする。** 選択を聞かれたら、そのまま Enter を押す。表示されたコードをブラウザに入れる。

5. **ブラウザで Claude にログインする。**

6. **あとは Claude に任せる。** アプリ、git、SSH 鍵、macOS の設定、常駐サービスまで自動で進む。パスワードのダイアログ、ブラウザの承認、macOS の許可だけ、頼まれたら操作する。

止まったら、2 の 1 行をもう一度実行する。

## ライセンス

[Apache License 2.0](LICENSE)。Copyright 2026 akidon0000
