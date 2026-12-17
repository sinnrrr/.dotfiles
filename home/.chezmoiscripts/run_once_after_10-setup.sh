#!/bin/bash
set -euo pipefail
echo "==> Setup: packages, login shell, default apps, ~/Work folders"

brew file install -F file
"$(brew --prefix rustup)/bin/rustup" default stable
mise install --yes
ya pkg install --discard

fish=/opt/homebrew/bin/fish
grep -qx "$fish" /etc/shells || echo "$fish" | sudo tee -a /etc/shells
[ "$(dscl . -read "/Users/$USER" UserShell | awk '{print $2}')" = "$fish" ] || sudo chsh -s "$fish" "$USER"

duti -s org.mozilla.firefox http
duti -s org.mozilla.firefox pdf all
duti -s org.mozilla.firefox public.svg-image all
duti -s org.mozilla.firefox com.compuserve.gif all
duti -s md.obsidian net.daringfireball.markdown all

mkdir -p ~/Work/{repos,research,notes,wk,archive}
[[ "$(ls -led ~/Work)" == *"deny add_file,add_subdirectory"* ]] || chmod +a "everyone deny add_file,add_subdirectory" ~/Work

for app in Karabiner-Elements AeroSpace LinearMouse BetterDisplay WezTerm; do
  pgrep -qfi "$app" || open -a "$app" || true
done
