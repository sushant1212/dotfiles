#!/usr/bin/env bash

if [[ $# -eq 1 ]]; then
    selected=$1
else
    selected=$(find ~/projects ~/ETH ~/ETH/Thesis/ ~/github ~/RL ~/.config/ -mindepth 1 -maxdepth 1 -type d | fzf)
fi

if [[ -z $selected ]]; then
    exit 0
fi

selected_name=$(basename "$selected" | tr . _)

# create the session in the background (-d) so the windows below get made
# right away, then start on the nvim window
if ! tmux has-session -t="$selected_name" 2> /dev/null; then
    tmux new-session -ds "$selected_name" -n nvim -c "$selected"
    tmux send-keys -t "$selected_name:nvim" "nvim ." Enter
    tmux new-window -t "$selected_name:" -n claude -c "$selected"
    tmux send-keys -t "$selected_name:claude" "claude --resume" Enter
    tmux new-window -t "$selected_name:" -n zsh -c "$selected"
    tmux select-window -t "$selected_name:nvim"
fi

# outside tmux: attach; inside tmux: switch to it (attach would nest tmux)
if [[ -z $TMUX ]]; then
    tmux attach -t "$selected_name"
else
    tmux switch-client -t "$selected_name"
fi
