#!/bin/bash
# Usage: install/unix.sh [package...]   (default: shell git vim)
# Links each package's files into ~. Existing files are left alone.

shopt -s dotglob

[ $# -eq 0 ] && set -- shell git vim

for pkg in "$@"; do
  for src in "$PWD/$pkg"/*; do
    dest="$HOME/$(basename "$src")"
    if [ -e "$dest" ] || [ -L "$dest" ]; then
      [ "$(readlink "$dest")" = "$src" ] || echo "skipped $dest: already exists"
    else
      ln -sv "$src" "$dest"
    fi
  done
done
