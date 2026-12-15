#!/bin/sh
# Builds workspace 10 (portrait monitor) at login: btop, tclock, dtop, and dtop on
# fitping, stacked top to bottom. append_layout reserves the slots first so each
# window lands in its own row regardless of which app opens first.
# dtop rows use font 9 = kitty's 13pt default minus two 2pt zoom-out steps.
i3-msg -q "workspace number 10; append_layout $HOME/.config/i3/ws10-layout.json"
alacritty --class btop -e btop &
kitty --class ws10-tclock -e tclock &
kitty --class ws10-dtop -o font_size=9 -e dtop &

# The fitping key lives in 1Password's SSH agent, which starts with 1Password.
# Wait for its socket (no time limit), then give the agent a few seconds to settle.
agent="$HOME/.1password/agent.sock"
(
  while [ ! -S "$agent" ]; do sleep 1; done
  sleep 3
  kitty --class ws10-ssh -o font_size=9 -e ssh -t fitping '$SHELL -lc dtop'
) &

i3-msg -q "workspace number 1"
