if status is-interactive
    fastfetch
    echo

    # Modern Dev Aliases
    if command -q eza
        alias ls "eza --icons --group-directories-first"
        alias ll "eza -la --icons --group-directories-first"
        alias lt "eza --tree --level=2 --icons"
    end
    if command -q bat
        alias cat "bat --style=plain"
    end
    alias g "git"
    alias gs "git status -sb"
    alias gd "git diff"
    alias gp "git push"

    # Starship prompt (fallback to custom fish_prompt if not installed)
    if command -q starship
        set --export STARSHIP_CONFIG "$HOME/.config/starship/starship.toml"
        starship init fish | source
    end
end

function fish_prompt
    set_color cba6f7
    echo -n $USER'@'$hostname' '
    echo -n (prompt_pwd)
    set_color normal
    echo -n ' > '
end

fish_add_path ~/.local/bin

# bun
set --export BUN_INSTALL "$HOME/.bun"
fish_add_path "$BUN_INSTALL/bin"
