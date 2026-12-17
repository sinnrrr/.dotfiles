set fish_greeting

if type -q zoxide
    zoxide init fish | source
end

if type -q wt
    wt config shell init fish | source
end

if type -q fzf
    fzf --fish | source
end

fish_config theme choose catppuccin-mocha
set -g fish_prompt_pwd_dir_length 0

if test -f "$HOMEBREW_PREFIX/etc/brew-wrap.fish"
    source "$HOMEBREW_PREFIX/etc/brew-wrap.fish"
end

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init2.fish 2>/dev/null || :
