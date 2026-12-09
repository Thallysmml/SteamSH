#!/bin/bash

SCRIPT_DIR="$(dirname "$(readlink -f "${BASH_SOURCE}")")"

source "$SCRIPT_DIR/config.sh"
source "$SCRIPT_DIR/engine.sh"
source "$THIRD"

lib_func(){
	if [ -z "$APPID" ]; then
		echo "$INVALID_VALUE"
		exit 3
	fi

	LINE=$(grep "^${APPID}|" "$GAMES/library.conf")

	if [ -z "$LINE" ]; then
		echo "$INVALID_VALUE"
		exit 3
	fi

	GAME_NAME=$(echo "$LINE" | cut -d'|' -f2)
	PLATFORM=$(echo "$LINE" | cut -d'|' -f3)
	CUSTOM_EXE=$(echo "$LINE" | cut -d'|' -f4)
	ARGS=$(echo "$LINE" | cut -d'|' -f5)
	GAME_DIR="$(echo "$GAME_NAME" | tr -d ':/\\*?"<>|&')"
}

case "$1" in
	-p|--play)
		APPID="$2"
		lib_func
		if [ -n "$CUSTOM_EXE" ] && [ -f "$CUSTOM_EXE" ]; then
			TARGET="$CUSTOM_EXE"
			run_game
		else
			suboption_game
		fi
	;;
	-l|--list)
		SORTED_LIB=$(grep '^[0-9]' "$GAMES/library.conf" | sort -t'|' -k2,2f)
		if [ -z "$SORTED_LIB" ]; then
			echo "$LIB_NONE"
		else
			echo "$SORTED_LIB" | cut -d'|' -f1,2,3 --output-delimiter=' - '
		fi
	;;
	-i|--install)
		APPID="$2"
		if [ -z "$APPID" ]; then
			echo "$INVALID_VALUE"
			exit 3
		fi
		submenu_eng
	;;
	-u|--update)
		APPID="$2"
		lib_func
		submenu_upd
	;;
	-rm|--remove)
		APPID="$2"
		lib_func
		read -p "$LIB_DEL $GAME_NAME? $YES_NOT: " DELETEGAME
		if [[ "$DELETEGAME" == [YySs] ]]; then
			read -p "$LIB_DEL_PFX $YES_NOT: " DELETEPFX
			read -p "$LIB_DEL_CONFIRM " CONFIRM_DEL
			if [[ "$CONFIRM_DEL" == "$DELETE" ]]; then
				rm -rf "$GAMES/$GAME_DIR"
				sed -i "/^${APPID}|/d" "$GAMES/library.conf"
				if [[ "$DELETEPFX" == [YySs] ]]; then
					if [ "$PLATFORM" == "Linux" ]; then
						rm -rf "$ROOT/linuxprefix/$GAME_DIR"
					elif [ "$PLATFORM" == "Windows" ]; then
						rm -rf "$UMU/prefixes/$GAME_DIR"
					fi
				elif [[ "$DELETEPFX" == [Nn] ]]; then
					if [ "$PLATFORM" == "Linux" ]; then
						echo "$LIB_PFX$ROOT/linuxprefix/$GAME_DIR"
					elif [ "$PLATFORM" == "Windows" ]; then
						echo "$LIB_PFX$UMU/prefixes/$GAME_DIR"
					fi
				fi
			else
				echo "$GLOBAL_SEC"
			fi
		fi
	;;
	-upgrade|--upgrade)
		source "$INSTALLER"
		installer_func
	;;
	-v|--version)
		echo "SteamSH V$VERSION"
	;;
	-h|--help)
		echo "SteamSH V$VERSION - CLI"
		echo ""
		echo "Usage: steamsh [OPTION] [APPID]"
		echo ""
		echo "  -p,  --play <APPID>      Launch an installed game"
		echo "  -l,  --list              List installed games with AppID"
		echo "  -i,  --install <APPID>   Install a new game by AppID"
		echo "  -u,  --update <APPID>    Update an installed game"
		echo "  -rm, --remove <APPID>    Uninstall a game"
		echo "  -upgrade, --upgrade      Update SteamSH to the latest version"
		echo "  -v,  --version           Show SteamSH version"
		echo "  -h,  --help              Show this help message"
	;;
	*)
		echo "Command not found. Use 'steamsh --help' for available options."
		exit 1
	;;
esac

exit 0

