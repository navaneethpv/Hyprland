if status is-interactive
    # Commands to run in interactive sessions can go here
    fastfetch
    echo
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
