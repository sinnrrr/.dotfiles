#!/bin/bash
set -e

log() {
  echo "=== $1"
}

log "Setting macOS default settings..."
launchctl disable "user/$UID/com.apple.assistantd" # stop Siri services, https://term7.info/kill-siri/
launchctl disable "gui/$UID/com.apple.assistantd"
sudo launchctl disable 'system/com.apple.assistantd'
launchctl disable "user/$UID/com.apple.Siri.agent"
launchctl disable "gui/$UID/com.apple.Siri.agent"
sudo launchctl disable 'system/com.apple.Siri.agent'
sudo pmset -b displaysleep 30 # screen off after 30 min on battery
sudo pmset -c displaysleep 30 # screen off after 30 min on charger
mkdir -p "$HOME/Pictures/Screenshots" # screenshot folder
defaults write com.apple.assistant.support 'Siri Data Sharing Opt-In Status' -int 2 # no Siri data sharing
defaults write com.apple.assistant.support 'Assistant Enabled' -bool false # Siri off
defaults write com.apple.assistant.backedup 'Use device speaker for TTS' -int 3 # no Siri voice
defaults write com.apple.Siri 'StatusMenuVisible' -bool false # no Siri in menu bar
defaults write com.apple.Siri 'UserHasDeclinedEnable' -bool true # don't ask to enable Siri
defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add 64 '<dict><key>enabled</key><false/><key>value</key><dict><key>parameters</key><array><integer>32</integer><integer>49</integer><integer>1048576</integer></array><key>type</key><string>standard</string></dict></dict>' # no Cmd+Space Spotlight
defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add 65 '<dict><key>enabled</key><false/><key>value</key><dict><key>parameters</key><array><integer>32</integer><integer>49</integer><integer>1572864</integer></array><key>type</key><string>standard</string></dict></dict>' # no Finder search shortcut
defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add 160 '<dict><key>enabled</key><true/><key>value</key><dict><key>parameters</key><array><integer>100</integer><integer>2</integer><integer>1835008</integer></array><key>type</key><string>standard</string></dict></dict>' # Show Apps on Ctrl+Cmd+Option+D
defaults write NSGlobalDomain KeyRepeat -int 2 # fast key repeat
defaults write NSGlobalDomain InitialKeyRepeat -int 15 # short delay before repeat
defaults write NSGlobalDomain AppleKeyboardUIMode -int 3 # Tab moves between dialog buttons
defaults write com.github.wez.wezterm ApplePressAndHoldEnabled -bool false # key repeat instead of accent popup in WezTerm
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false # no autocorrect
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false # no auto capital letters
defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool false # no period on double space
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false # no curly quotes
defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false # no long dash from --
defaults write com.apple.dock autohide -bool true # hide Dock
defaults write com.apple.dock autohide-delay -float 1000 # never show Dock on hover
for corner in tl tr bl br; do
  defaults write com.apple.dock "wvous-$corner-corner" -int 0 # no hot corner action
  defaults write com.apple.dock "wvous-$corner-modifier" -int 0
done
defaults write com.apple.WindowManager GloballyEnabled -bool false # Stage Manager off
defaults write com.apple.WindowManager EnableStandardClickToShowDesktop -bool false # no click wallpaper to show desktop
defaults write NSGlobalDomain NSWindowShouldDragOnGesture -bool true # Ctrl+Cmd drag window from anywhere
defaults write NSGlobalDomain com.apple.sound.uiaudio.enabled -int 0 # no UI sounds
defaults write NSGlobalDomain AppleShowAllExtensions -bool true # show file extensions
defaults write com.apple.finder AppleShowAllFiles -bool true # show hidden files
defaults write com.apple.finder ShowPathbar -bool true # folder path at bottom
defaults write com.apple.finder ShowStatusBar -bool true # item count and free space
defaults write com.apple.finder FXPreferredViewStyle -string Nlsv # list view
defaults write com.apple.finder FXDefaultSearchScope -string SCcf # search current folder
defaults write com.apple.finder ShowExternalHardDrivesOnDesktop -bool false # no external drives on desktop
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true # no .DS_Store on network drives
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode2 -bool true # full save dialog
defaults write NSGlobalDomain PMPrintingExpandedStateForPrint2 -bool true # full print dialog
defaults write NSGlobalDomain NSDocumentSaveNewDocumentsToCloud -bool false # save new files to Mac, not iCloud
defaults write com.apple.screencapture location -string "$HOME/Pictures/Screenshots" # screenshot folder
/System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u
killall Dock Finder 2>/dev/null || true

WALLPAPER="$(dirname "${BASH_SOURCE[0]}")/../work/wallpaper.heic"
if [ -f "$WALLPAPER" ]; then
  log "Setting wallpaper..."
  osascript -e "tell application \"System Events\" to set picture of every desktop to \"$WALLPAPER\""
fi

log "Making sure all Brew packages are installed and up to date..."
if command -v brew >/dev/null 2>&1; then
  if ! brew list brew-file >/dev/null 2>&1; then
    brew install rcmdnk/file/brew-file
  fi
  brew file install -F file
  PATH="$(brew --prefix rustup)/bin:$PATH"
  export PATH
  rustup default stable
fi

log "Setting Fish as default shell..."
if command -v fish >/dev/null 2>&1; then
  FISH_PATH=$(which fish)
  if ! grep -qx "$FISH_PATH" /etc/shells; then
    echo "$FISH_PATH" | sudo tee -a /etc/shells
  fi
  sudo chsh -s "$FISH_PATH" "$USER"
fi

log "Installing mise tools..."
if command -v mise >/dev/null 2>&1; then
  mise install --yes
fi

log "Setting Firefox as default browser and PDF viewer..."
if command -v duti >/dev/null 2>&1; then
  duti -s org.mozilla.firefox http
  duti -s org.mozilla.firefox pdf all
  duti -s org.mozilla.firefox public.svg-image all
  duti -s org.mozilla.firefox com.compuserve.gif all
  duti -s org.mozilla.firefox net.daringfireball.markdown all
fi

log "Installing Yazi packages..."
if command -v ya >/dev/null 2>&1; then
  ya pkg install --discard
fi

mkdir -p ~/Work/{repos,research,notes,wk,archive}
chmod +a "everyone deny add_file,add_subdirectory" ~/Work

log "Setting up kanata..."
if command -v kanata >/dev/null 2>&1; then
  VHID_VERSION=8.9.0
  VHID_DAEMON="/Library/Application Support/org.pqrs/Karabiner-DriverKit-VirtualHIDDevice/Applications/Karabiner-VirtualHIDDevice-Daemon.app/Contents/MacOS/Karabiner-VirtualHIDDevice-Daemon"
  VHID_PLIST=/Library/LaunchDaemons/org.pqrs.Karabiner-VirtualHIDDevice-Daemon.plist
  if [ ! -x "$VHID_DAEMON" ]; then
    PKG="$(mktemp -d)/vhid.pkg"
    curl -fsSL -o "$PKG" "https://github.com/pqrs-org/Karabiner-DriverKit-VirtualHIDDevice/releases/download/v$VHID_VERSION/Karabiner-DriverKit-VirtualHIDDevice-$VHID_VERSION.pkg"
    sudo installer -pkg "$PKG" -target /
    sudo /Applications/.Karabiner-VirtualHIDDevice-Manager.app/Contents/MacOS/Karabiner-VirtualHIDDevice-Manager forceActivate
  fi
  if [ ! -f "$VHID_PLIST" ]; then
    sudo tee "$VHID_PLIST" >/dev/null <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key><string>org.pqrs.Karabiner-VirtualHIDDevice-Daemon</string>
  <key>ProgramArguments</key><array><string>$VHID_DAEMON</string></array>
  <key>RunAtLoad</key><true/>
  <key>KeepAlive</key><true/>
</dict>
</plist>
EOF
    sudo launchctl bootstrap system "$VHID_PLIST"
  fi
  sudo brew services start kanata
fi

log "Launching AeroSpace, Thaw, LinearMouse, BetterDisplay, and WezTerm..."
open -a "AeroSpace"
open -a "Thaw"
pgrep -q "LinearMouse" || open -a "LinearMouse"
pgrep -q "BetterDisplay" || open -a "BetterDisplay"
pgrep -q "wezterm-gui" || open -a "WezTerm"

log "Changes applied. Some changes may require a restart to take effect."
