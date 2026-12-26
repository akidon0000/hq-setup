# hq-public

**初回セットアップのみに使用。** 初期化した Mac や新しい Mac を、[akidon0000](https://github.com/akidon0000) の環境に整えるための入口。

設定の本体は非公開のリポジトリ（hq）にあるので、akidon0000 の GitHub アカウントでログインできないと途中で止まる。

## 使い方

1. macOS の初期設定を終え、「ターミナル」を開く。
2. 次の 1 行を実行する。

   ```bash
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/akidon0000/hq-public/main/setup.sh)"
   ```

3. 画面の案内に従って、次の操作をする。
   - Mac のパスワードを入れる
   - ブラウザで GitHub にログインし、表示されたコードを入れる
   - この Mac がどれかを番号で選ぶ
   - App Store などにサインインする

途中で止まったら、エラーを直して同じ 1 行をもう一度実行する。終わっている所は飛ばす。

## やること

1. Homebrew、GitHub CLI、Claude Code を入れる
2. GitHub にログインし、hq を clone する
3. hq のスクリプトで、アプリ、SSH 鍵、git、シェル、エディタを設定する

2 回目からは hq を直接使う。このリポジトリは使わない。

## ライセンス

[Apache License 2.0](LICENSE)。Copyright 2026 akidon0000
