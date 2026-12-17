#!/bin/bash
set -euo pipefail
echo "==> Bootstrap: Xcode tools, Homebrew, brew-file"

if ! xcode-select -p >/dev/null 2>&1; then
  xcode-select --install
  echo "Finish the Command Line Tools install, then run chezmoi apply again." >&2
  exit 1
fi

command -v brew >/dev/null || /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
command -v brew-file >/dev/null || brew install rcmdnk/file/brew-file
