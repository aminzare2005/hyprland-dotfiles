source /usr/share/cachyos-fish-config/cachyos-config.fish

# Disable default greeting for clean terminal startup
set -g fish_greeting

# Aliases
alias ff="fastfetch"

# Starship prompt
if status is-interactive; and type -q starship
    starship init fish | source
end

# Added by Antigravity CLI installer
set -gx PATH "/home/amin/.local/bin" $PATH
