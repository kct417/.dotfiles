#!/usr/bin/env bash

output_dir="$root_dir/build"
mkdir -p "$output_dir"

if [ "$1" = "install" ]; then
	echo "--- blesh/install.sh ---"

	if [ ! -f ~/.local/share/blesh/ble.sh ]; then
		curl -vL --output-dir "$output_dir" https://github.com/akinomyoga/ble.sh/releases/download/nightly/ble-nightly.tar.xz | tar xJf -
		bash "$output_dir"/ble-nightly/ble.sh --install ~/.local/share
		rm -vr "$output_dir"/ble-nightly
	fi

elif [ "$1" = 'init' ]; then
	echo "--- blesh/init.sh ---"

elif [ "$1" = 'uninstall' ]; then
	echo "--- blesh/uninstall.sh ---"

	rm -vr ~/.local/share/blesh ~/.local/state/blesh

fi
