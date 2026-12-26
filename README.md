# hq-public

**初回セットアップのみに使用。** 初期化した Mac を akidon0000 の環境に整える入口。設定の本体は非公開の hq にあり、akidon0000 の GitHub アカウントが要る。

## 手順

初期化したあと、上から順に進める。

1. **macOS の初期設定をする。** Wi-Fi と Apple Account を設定し、アカウント名を `akidon-<機種>-<チップ>-<メモリ>-<ストレージ>` にする（例: `akidon-macmini-m4-32gb-1tb`）。

2. **「ターミナル」を開き、次の 1 行を実行する。**

   ```bash
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/akidon0000/hq-public/main/setup.sh)"
   ```

3. **Mac のパスワードを入れる。** Homebrew と GitHub CLI が入る。このあともダイアログで何度か聞かれる。

4. **GitHub にログインする。** 表示されたコードをブラウザに入れて承認する。

5. **Claude にログインする。** Claude Code が入り、ブラウザが開くので承認する。

6. **この Mac を番号で選ぶ。** 一覧に無ければ `none`。アプリ、SSH 鍵、git、シェル、Claude Code の設定が入る。

7. **App Store にサインインし、Enter を押す。** Xcode などが入る。時間がかかる。

8. **常駐サービスのある Mac だけ: Tailscale にログインし、Enter を押す。** その前に、[管理画面](https://login.tailscale.com/admin/machines)で初期化前の同じ端末を消しておく。続けて秘密の値を聞かれる。使わないサービスはキャンセルする。

9. **「初回セットアップが終わった」と出たら、新しいターミナルで Claude を起動する。**

   ```bash
   cd ~/ghq/github.com/akidon0000/hq
   claude
   ```

10. **Claude に残りを頼む。** macOS の許可、Xcode のサインイン、MCP の認証（`/mcp`）などを順に案内してもらう。

    ```text
    Docs/handbook/setup.md の残りを進めて
    ```

11. **再起動してログインし、Claude に「setup.md の確認を流して」と頼む。** 問題が無ければ完了。このあとは hq を直接使う。

途中で止まったら、エラーを直して 2 の 1 行をもう一度実行する。終わっている所は飛ばす。

## ライセンス

[Apache License 2.0](LICENSE)。Copyright 2026 akidon0000
