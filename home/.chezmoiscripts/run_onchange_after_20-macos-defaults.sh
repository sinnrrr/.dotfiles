#!/bin/bash
set -euo pipefail
echo "==> macOS defaults: Siri off, display sleep, Finder, Dock and keyboard settings"
echo "    sudo needs your Mac password to turn off Siri services and set display sleep."
sudo -v

# Re-runs when this script changes.
launchctl disable "user/$UID/com.apple.assistantd" # stop Siri services, https://term7.info/kill-siri/
launchctl disable "gui/$UID/com.apple.assistantd"
sudo launchctl disable 'system/com.apple.assistantd'
launchctl disable "user/$UID/com.apple.Siri.agent"
launchctl disable "gui/$UID/com.apple.Siri.agent"
sudo launchctl disable 'system/com.apple.Siri.agent'
sudo pmset -b displaysleep 30                                                       # screen off after 30 min on battery
sudo pmset -c displaysleep 30                                                       # screen off after 30 min on charger
mkdir -p "$HOME/Pictures/Screenshots"                                               # screenshot folder
defaults write com.apple.assistant.support 'Siri Data Sharing Opt-In Status' -int 2 # no Siri data sharing
defaults write com.apple.assistant.support 'Assistant Enabled' -bool false          # Siri off
defaults write com.apple.assistant.backedup 'Use device speaker for TTS' -int 3     # no Siri voice
defaults write com.apple.Siri 'StatusMenuVisible' -bool false                       # no Siri in menu bar
defaults write com.apple.Siri 'UserHasDeclinedEnable' -bool true                    # don't ask to enable Siri

defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add 64 '<dict><key>enabled</key><false/><key>value</key><dict><key>parameters</key><array><integer>32</integer><integer>49</integer><integer>1048576</integer></array><key>type</key><string>standard</string></dict></dict>'  # no Cmd+Space Spotlight
defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add 65 '<dict><key>enabled</key><false/><key>value</key><dict><key>parameters</key><array><integer>32</integer><integer>49</integer><integer>1572864</integer></array><key>type</key><string>standard</string></dict></dict>'  # no Finder search shortcut
defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add 160 '<dict><key>enabled</key><false/><key>value</key><dict><key>parameters</key><array><integer>100</integer><integer>2</integer><integer>1835008</integer></array><key>type</key><string>standard</string></dict></dict>' # no Show Apps on Hyper+D, Vicinae uses it

defaults write -g NSUserKeyEquivalents -dict-add "Lock Screen" "$(printf '~\033')" # lock screen on physical Cmd+Escape (Karabiner swaps Cmd/Option)
defaults write NSGlobalDomain KeyRepeat -int 2                                     # fast key repeat
defaults write NSGlobalDomain InitialKeyRepeat -int 15                             # short delay before repeat
defaults write NSGlobalDomain AppleKeyboardUIMode -int 3                           # Tab moves between dialog buttons
defaults write com.github.wez.wezterm ApplePressAndHoldEnabled -bool false         # key repeat instead of accent popup in WezTerm
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false     # no autocorrect
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false         # no auto capital letters
defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool false     # no period on double space
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false      # no curly quotes
defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false       # no long dash from --
defaults write com.apple.dock autohide -bool true                                  # hide Dock
defaults write com.apple.dock autohide-delay -float 1000                           # never show Dock on hover
for corner in tl tr bl br; do
  defaults write com.apple.dock "wvous-$corner-corner" -int 0 # no hot corner action
  defaults write com.apple.dock "wvous-$corner-modifier" -int 0
done
defaults write com.apple.WindowManager GloballyEnabled -bool false                   # Stage Manager off
defaults write com.apple.WindowManager EnableStandardClickToShowDesktop -bool false  # no click wallpaper to show desktop
defaults write NSGlobalDomain NSWindowShouldDragOnGesture -bool true                 # Ctrl+Cmd drag window from anywhere
defaults write NSGlobalDomain com.apple.sound.uiaudio.enabled -int 0                 # no UI sounds
defaults write NSGlobalDomain AppleShowAllExtensions -bool true                      # show file extensions
defaults write com.apple.finder CreateDesktop -bool true                             # keep drag selection on desktop
defaults write com.apple.WindowManager StandardHideDesktopIcons -bool true           # hide desktop icons
defaults write com.apple.finder AppleShowAllFiles -bool true                         # show hidden files
defaults write com.apple.finder ShowPathbar -bool true                               # folder path at bottom
defaults write com.apple.finder ShowStatusBar -bool true                             # item count and free space
defaults write com.apple.finder FXPreferredViewStyle -string Nlsv                    # list view
defaults write com.apple.finder FXDefaultSearchScope -string SCcf                    # search current folder
defaults write com.apple.finder ShowExternalHardDrivesOnDesktop -bool false          # no external drives on desktop
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true         # no .DS_Store on network drives
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode2 -bool true         # full save dialog
defaults write NSGlobalDomain PMPrintingExpandedStateForPrint2 -bool true            # full print dialog
defaults write NSGlobalDomain NSDocumentSaveNewDocumentsToCloud -bool false          # save new files to Mac, not iCloud
defaults write com.apple.screencapture location -string "$HOME/Pictures/Screenshots" # screenshot folder
/System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u
killall Dock Finder 2>/dev/null || true
