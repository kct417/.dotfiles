#!/usr/bin/env bash

output_dir="$root_dir/build"
mkdir -p "$output_dir"

if [ "$1" = install ]; then
	echo "--- lazygit/install.sh ---"

	if ! command -v lazygit >/dev/null 2>&1; then
		LAZYGIT_VERSION=$(curl -s "https://api.github.com/repos/jesseduffield/lazygit/releases/latest" | \grep -Po '"tag_name": *"v\K[^"]*')
		if [[ $(uname -m) == "aarch64" ]]; then BASENAME=Linux_arm64; else BASENAME=Linux_x86_64; fi
		url="https://github.com/jesseduffield/lazygit/releases/download/v${LAZYGIT_VERSION}/lazygit_${LAZYGIT_VERSION}_$BASENAME.tar.gz"

		curl -vLo "$output_dir/lazygit.tar.gz" "$url"
		tar -xf "$output_dir/lazygit.tar.gz" -C "$output_dir" lazygit
		install -D "$output_dir/lazygit" "$HOME/.local/bin/lazygit"

		rm -v "$output_dir/lazygit" "$output_dir/lazygit.tar.gz"
	fi

elif [ "$1" = "init" ]; then
	echo "--- lazygit/init.sh ---"

elif [ "$1" = uninstall ]; then
	echo "--- lazygit/uninstall.sh ---"

	rm -v ~/.local/bin/lazygit

fi
