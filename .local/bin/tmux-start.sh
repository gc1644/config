#!/usr/bin/env bash

SESSION="main"

tmux kill-session -t $SESSION 2>/dev/null || true

tmux new-session -d -s $SESSION -n "shell" "/home/gleb/.local/bin/update.sh"

tmux new-window -t $SESSION:2 -n "nvim"
tmux send-keys -t $SESSION:2 "nvim" C-m

tmux new-window -t $SESSION:3 -n "remote"
tmux send-keys -t $SESSION:3 "ssh ubuntu" C-m
tmux send-keys -t $SESSION:3 "neofetch" C-m

tmux new-window -t $SESSION:4 -n "music"
tmux send-keys -t $SESSION:4 "ncmpcpp" C-m

tmux new-window -t $SESSION:5 -n "mail"
tmux send-keys -t $SESSION:5 "neomutt" C-m
tmux send-keys -t $SESSION:5 F5

tmux select-window -t $SESSION:1

tmux attach-session -t $SESSION
