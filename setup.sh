#!/bin/bash
# 初期化した Mac の初回セットアップの入口。使い方は README.md。
# GitHub と Claude にログインし、非公開の hq を clone したら、続きを Claude に任せる。
# このリポジトリは公開なので、秘密の値や会社の情報を書かない。
set -euo pipefail

main() {
  local hq="$HOME/ghq/github.com/akidon0000/hq"
  local claude="$HOME/.local/bin/claude"

  if [ "$(uname -sm)" != "Darwin arm64" ]; then
    echo "Apple シリコンの Mac で実行する" >&2
    exit 1
  fi

  echo "== Homebrew"
  if [ ! -x /opt/homebrew/bin/brew ]; then
    sudo -v
    NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  fi
  eval "$(/opt/homebrew/bin/brew shellenv)"
  command -v gh >/dev/null || brew install gh

  echo "== GitHub"
  gh auth status --hostname github.com >/dev/null 2>&1 ||
    gh auth login --hostname github.com --git-protocol https --web --skip-ssh-key --scopes admin:public_key

  echo "== Claude Code"
  [ -x "$claude" ] || curl -fsSL https://claude.ai/install.sh | bash
  "$claude" auth status >/dev/null 2>&1 || "$claude" auth login

  echo "== hq"
  if [ -d "$hq/.git" ]; then
    git -C "$hq" pull --rebase || echo "hq を更新できなかった。今ある内容で進める" >&2
  else
    gh repo clone akidon0000/hq "$hq"
  fi

  echo "== ここからは Claude が進める"
  cd "$hq"
  # 長くかかるので、終わるまで眠らせない
  exec caffeinate -is "$claude" --permission-mode auto \
    "この Mac の初回セットアップをして。Docs/handbook/setup.md の「Claude がやること」を最後まで進めて。途中で確認は要らない。人の操作が要る所だけ頼んで。"
}

main
