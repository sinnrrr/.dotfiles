#!/bin/bash
set -euo pipefail
echo "==> Bootstrap: Homebrew, brew-file"

command -v brew >/dev/null || /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
command -v brew-file >/dev/null || brew install rcmdnk/file/brew-file
