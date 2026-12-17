function lg
    set -l out (mktemp -t "lazygit-newdir.XXXXXX")
    LAZYGIT_NEW_DIR_FILE=$out command lazygit $argv
    set -l dir (cat -- $out 2>/dev/null)
    rm -f -- $out
    if test -n "$dir"; and test "$dir" != "$PWD"
        builtin cd -- "$dir"
    end
end
