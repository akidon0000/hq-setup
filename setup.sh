#!/bin/bash
# 初期化した Mac の初回セットアップの入口。使い方は README.md。
# アカウント名を機種に合わせ、GitHub と Claude にログインし、非公開の hq を clone したら、続きを Claude に任せる。
# このリポジトリは公開なので、秘密の値や会社の情報を書かない。
set -euo pipefail

# Mac のパスワードを最初に 1 回だけ聞き、ログインキーチェーンに置く。hq の scripts/sudo_askpass.sh も同じ項目を読む
SUDO_ITEM=(-a hq-setup -s hq-setup-sudo)

check_sudo_password() {
  # -k を付け、前の認証が残っていても必ず確かめる
  printf '%s\n' "$1" | sudo -S -k -p '' true 2>/dev/null
}

save_sudo_password() {
  local password="" tries=0
  password="$(security find-generic-password "${SUDO_ITEM[@]}" -w 2>/dev/null | base64 -d)" || password=""
  # 保存した値が無い、または合わないときだけ聞く
  until [ -n "$password" ] && check_sudo_password "$password"; do
    tries=$((tries + 1))
    if [ "$tries" -gt 3 ]; then echo "パスワードを確かめられなかった" >&2; exit 1; fi
    IFS= read -rsp "Mac のパスワード（キーチェーンに保存し、次からは聞かない）: " password
    echo
  done
  # 引数に書くと ps で見えるので、標準入力から渡す
  printf 'add-generic-password -U %s -w %s\n' "${SUDO_ITEM[*]}" "$(printf '%s' "$password" | base64)" | security -i >/dev/null
  # hq を clone するまでの間に使う。中にパスワードは書かない
  SUDO_ASKPASS="$(mktemp)"
  export SUDO_ASKPASS
  trap 'rm -f "$SUDO_ASKPASS"' EXIT
  cat > "$SUDO_ASKPASS" <<'ASKPASS'
#!/bin/bash
security find-generic-password -a hq-setup -s hq-setup-sudo -w | base64 -d
echo
ASKPASS
  chmod 700 "$SUDO_ASKPASS"
}

save_bitwarden_token() {
  # hq の scripts/setup_secrets.sh と同じ項目に置く。正しく読めるかは、そちらが bws を入れてから確かめる
  local item=(-a ai-reader -s bws-access-token) token=""
  if security find-generic-password "${item[@]}" >/dev/null 2>&1; then return; fi
  # iCloud キーチェーンは、権限を付けて署名したアプリからしか読めない。同期済みのパスワードアプリからコピーしてもらう
  echo "パスワードアプリの「Bitwarden ai-reader」のパスワードをコピーして貼る。"
  echo "無ければ、Apple Account でサインインして同期を待つか、発行する: https://vault.bitwarden.com/#/sm"
  open -a Passwords || true
  while :; do
    IFS= read -rsp "アクセストークン（キーチェーンに保存し、次からは聞かない。使わないなら空のまま Enter）: " token
    echo
    if [ -z "$token" ]; then return; fi
    if [[ "$token" =~ ^0\.[0-9a-f-]{36}\.[A-Za-z0-9]+:[A-Za-z0-9+/=]+$ ]]; then break; fi
    echo "アクセストークンの形になっていないので、もう一度" >&2
  done
  printf 'add-generic-password -U %s -w %s\n' "${item[*]}" "$token" | security -i >/dev/null
}

account_name() {
  # akidon-<機種>-<チップ>-<メモリ>-<ストレージ>。例: akidon-macmini-m4-32gb-1tb
  local model chip memory storage
  model="$(system_profiler SPHardwareDataType | sed -n 's/^ *Model Name: //p')"
  chip="$(sysctl -n machdep.cpu.brand_string)"
  memory="$(($(sysctl -n hw.memsize) / 1024 / 1024 / 1024))gb"
  storage="$(diskutil info -plist disk0 | plutil -extract TotalSize raw -)"
  storage="$((storage / 1000 / 1000 / 1000))"
  if [ "$storage" -ge 1000 ]; then storage="$((storage / 1000))tb"; else storage="$((storage / 10 * 10))gb"; fi
  # 250GB や 500GB と測れるものは、製品の表記に合わせる
  case "$storage" in 250gb) storage=256gb ;; 500gb) storage=512gb ;; esac
  echo "akidon-$model-${chip#Apple }-$memory-$storage" | tr '[:upper:]' '[:lower:]' | tr -d ' '
}

rename_account() {
  # 初期化直後だけ行う。使用中の Mac では何もしない。
  # ホームフォルダは変えない。変えるには「ターミナル」へのフルディスクアクセスの許可が要り、人の操作が増えるため
  local hq="$1" old new
  old="$(id -un)"
  new="$(account_name)"
  if [ "$old" = "$new" ] || [ -e /opt/homebrew/bin/brew ] || [ -d "$hq" ]; then
    return
  fi
  echo "== アカウント名を $old から $new に変える"
  sudo -A bash -s "$old" "$new" <<'ROOT' || echo "変えきれなかった。今の名前（$(id -un)）のまま進める" >&2
set -euo pipefail
old="$1" new="$2"
[[ "$new" =~ ^[a-z][a-z0-9-]+$ ]] || { echo "使えない名前: $new" >&2; exit 1; }
if dscl . -read "/Users/$new" >/dev/null 2>&1; then echo "$new は既にある" >&2; exit 1; fi
dscl . -change "/Users/$old" RecordName "$old" "$new"
dscl . -create "/Users/$new" RealName "$new"
# 本人が書き換えてよい項目と、グループの所属も名前で持っている
for key in $(dscl . -read "/Users/$new" | sed -n "s/^dsAttrTypeNative:\(_writers_[A-Za-z]*\): $old\$/\1/p"); do
  dscl . -create "/Users/$new" "$key" "$new"
done
for group in $(dscl . -list /Groups GroupMembership | awk -v n="$old" '{for (i = 2; i <= NF; i++) if ($i == n) print $1}'); do
  dscl . -change "/Groups/$group" GroupMembership "$old" "$new"
done
if [ "$(defaults read /Library/Preferences/com.apple.loginwindow autoLoginUser 2>/dev/null)" = "$old" ]; then
  defaults write /Library/Preferences/com.apple.loginwindow autoLoginUser "$new"
fi
# FileVault の起動画面に出る名前を更新する
diskutil quiet apfs updatePreboot /
ROOT
  # 今のログインの環境変数は古い名前のまま。Claude Code はこの名前で認証情報をキーチェーンに保存する
  USER="$(id -un)"
  export USER LOGNAME="$USER"
}

main() {
  local hq="$HOME/ghq/github.com/akidon0000/hq"
  local claude="$HOME/.local/bin/claude"

  if [ "$(uname -sm)" != "Darwin arm64" ]; then
    echo "Apple シリコンの Mac で実行する" >&2
    exit 1
  fi

  save_sudo_password
  save_bitwarden_token
  rename_account "$hq"

  echo "== Homebrew"
  if [ ! -x /opt/homebrew/bin/brew ]; then
    NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  fi
  eval "$(/opt/homebrew/bin/brew shellenv)"
  command -v gh >/dev/null || brew install gh

  echo "== GitHub"
  if ! gh auth status --hostname github.com >/dev/null 2>&1; then
    # gh のトークンは期限付きで、git にも gh 経由で渡す必要がある。先に設定しておくと、ログイン中に質問されない
    gh auth setup-git --hostname github.com --force
    gh auth login --hostname github.com --git-protocol https --web --skip-ssh-key --scopes admin:public_key
  fi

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
  # ここからは hq の scripts/sudo_askpass.sh を使わせる
  env -u SUDO_ASKPASS caffeinate -is "$claude" --permission-mode auto \
    "この Mac の初回セットアップをして。Docs/handbook/setup.md の「Claude がやること」を最後まで進めて。途中で確認は要らない。人の操作が要る所だけ頼んで。手順に間違いや実際と違う所を見つけたら、その場で hq の手順書やスクリプトも直し、commit して push して。最後に、直した所を報告して。sudo のパスワードはキーチェーンに置いてあり、スクリプトが自動で使う。値を読み出したり表示したりしないで。"
}

main
