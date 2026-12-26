#!/bin/bash
# 初期化した Mac の初回セットアップの入口。使い方は README.md。
# GitHub にログインして非公開の hq を clone し、続きを hq のスクリプトに任せる。
# このリポジトリは公開なので、秘密の値や会社の情報を書かない。
set -euo pipefail

main() {
  local hq="$HOME/ghq/github.com/akidon0000/hq"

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
  [ -x "$HOME/.local/bin/claude" ] || curl -fsSL https://claude.ai/install.sh | bash
  # hq の MCP の同期が ~/.claude.json を使うので、hq より先にログインしておく
  "$HOME/.local/bin/claude" auth status >/dev/null 2>&1 ||
    "$HOME/.local/bin/claude" auth login ||
    echo "Claude にログインできなかった。あとで claude auth login を実行する" >&2

  echo "== hq"
  if [ -d "$hq/.git" ]; then
    git -C "$hq" pull --rebase
  else
    gh repo clone akidon0000/hq "$hq"
  fi

  "$hq/scripts/first_setup.sh" "$@"
}

main "$@"
