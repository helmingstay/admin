#!/usr/bin/env bash
# Link this branch's dotfiles into $HOME inside the container, as carya links its own.
# Safe to re-run. An existing file that isn't a link is moved aside to <name>.pre-admin.
set -euo pipefail
here="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"

link() { # <path relative to dotfiles/ and to $HOME>
  local src="$here/dotfiles/$1" dst="$HOME/$1"
  mkdir -p "$(dirname "$dst")"
  if [[ -e $dst && ! -L $dst ]]; then
    mv "$dst" "$dst.pre-admin"
    echo "moved aside: $dst.pre-admin"
  fi
  ln -sfn "$src" "$dst"
  echo "$dst -> $src"
}

link .zshrc
link .inputrc
link .vimrc
link .config/zellij/config.kdl
link .config/zellij/layouts/tmux.kdl
