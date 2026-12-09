#!/bin/bash

SCRIPT_DIR="$(dirname "$(readlink -f "${BASH_SOURCE}")")"

source "$SCRIPT_DIR/source/config.sh"

if [ -n "$1" ]; then
	source "$FIFTH"
fi

if [ -z "$USER_STEAM" ]; then
	chmod +x "$SCRIPT_DIR"/source/*.sh
	chmod +x "$UMU/umu-run"
	
	language_func

	shortcut_func

	nickname_func
fi

clear
[ ! -f "$GOLD/name/account_name.txt" ] && printf "%s" "$USER_STEAM" > "$GOLD/name/account_name.txt"
[ ! -d "$GAMES" ] && mkdir -p "$GAMES"
exec "$FIRST"
