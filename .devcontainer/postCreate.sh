#!/usr/bin/env bash
set -e

sudo apt-get update
sudo apt-get install -y sl

if ! grep -qxF 'export PATH="$PATH:/usr/games"' "$HOME/.bashrc"; then
  printf '\nexport PATH="$PATH:/usr/games"\n' >> "$HOME/.bashrc"
fi
