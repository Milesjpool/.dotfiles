#!/bin/zsh

./install/unix.sh

git submodule init
git submodule update

./install/unix.sh zsh
