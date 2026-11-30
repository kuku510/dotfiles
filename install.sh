#!/bin/bash

for conf_file in bashrc tmux.conf gitconfig; do
	path="$HOME/.$conf_file"
	tpath="$HOME/dotfiles/$conf_file"

	if [ -L "$path" ]; then
		ln -sf "$tpath" "$path"
	elif [ -e "$path" ]; then
		mv "$path" "$path".bak
		ln -s "$tpath" "$path"
	else
		ln -s "$tpath" "$path"
	fi
done
