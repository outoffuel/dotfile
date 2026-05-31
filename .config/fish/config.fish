if status is-interactive
    # Commands to run in interactive sessions can go here
end

# ==========================================
# モダンCLIツールへの置き換え (Fish Shell版)
# ==========================================

# ls -> eza
if type -q eza
    abbr -a ls eza
    abbr -a ll eza -l
    abbr -a la eza -la
    abbr -a lt eza -T
end

# cat -> bat
if type -q bat
    abbr -a cat bat
end

# grep -> rg (ripgrep)
if type -q rg
    abbr -a grep rg
end

# find -> fd
if type -q fd
    abbr -a find fd
end

# top -> btm (bottom)
if type -q btm
    abbr -a top btm
end


# du -> dust
if type -q dust
    abbr -a du dust
end

# cd -> z (zoxide)
# ※zoxideは独自の初期化スクリプトを読み込みます
if type -q zoxide
    zoxide init fish | source
end
if not set -q VSCODE_CWD;   status --is-login; and status --is-interactive; and exec byobu-launcher;end