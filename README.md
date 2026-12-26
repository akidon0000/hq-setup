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
   - ブラウザで Claude にログインする
   - この Mac がどれかを番号で選ぶ
   - App Store などにサインインする

途中で止まったら、エラーを直して同じ 1 行をもう一度実行する。終わっている所は飛ばす。

## やること

1. Homebrew と GitHub CLI を入れ、GitHub にログインする
2. Claude Code を入れ、ログインする
3. hq を clone する
4. hq のスクリプトで、アプリ、SSH 鍵、git、シェル、エディタ、Claude Code の設定（指示、スキル、フック、MCP）を入れる

## Claude Code

上の 1 行に、インストールとログインが入っている。終わったら新しいターミナルを開き、残りの作業を Claude に任せる。

```bash
cd ~/ghq/github.com/akidon0000/hq
claude
```

```text
Docs/handbook/setup.md の残りを進めて
```

Claude Code だけを手で入れるときは、次を実行する。

```bash
curl -fsSL https://claude.ai/install.sh | bash
~/.local/bin/claude auth login
```

MCP サーバーの認証は、Claude Code の中で `/mcp` を開いて行う。

2 回目からは hq を直接使う。このリポジトリは使わない。

## ライセンス

[Apache License 2.0](LICENSE)。Copyright 2026 akidon0000
