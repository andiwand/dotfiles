#!/bin/sh
# Set up a new machine: install chezmoi into ~/.local/bin and apply these dotfiles.
#   sh -c "$(curl -fsLS https://raw.githubusercontent.com/andiwand/dotfiles/main/install.sh)"
set -eu
bin="$HOME/.local/bin"
if ! command -v chezmoi >/dev/null 2>&1 && [ ! -x "$bin/chezmoi" ]; then
  sh -c "$(curl -fsLS https://get.chezmoi.io)" -- -b "$bin"
fi
chezmoi="$(command -v chezmoi || echo "$bin/chezmoi")"
exec "$chezmoi" init --apply andiwand
