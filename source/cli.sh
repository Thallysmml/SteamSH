#!/bin/bash

SCRIPT_DIR="$(dirname "$(readlink -f "${BASH_SOURCE}")")"

source "$SCRIPT_DIR/config.sh"
source "$SCRIPT_DIR/engine.sh"
source "$THIRD"

lib_func(){
	[ -z "$APPID" ] && echo "$INVALID_VALUE" && exit 3

	LINE=$(grep "^${APPID}|" "$GAMES/library.conf")

	[ -z "$LINE" ] && echo "$INVALID_VALUE" && exit 3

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
		[ -z "$SORTED_LIB" ] && echo "$LIB_NONE" && exit 0
		echo "$SORTED_LIB" | cut -d'|' -f1,2,3 --output-delimiter=' - '
	;;
	-i|--install)
		APPID="$2"
		[ -z "$APPID" ] && echo "$INVALID_VALUE" && exit 3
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
		unset_func(){ unset DELETEPFX DELETEGAME CONFIRMATION
		}
		while true; do
		read -p "$LIB_DEL $GAME_NAME? $YES_NOT: " DELETEGAME
		[[ "$DELETEGAME" == [Nn] ]] && unset_func && exit 0
		[[ "$DELETEGAME" == [YySs] ]] && read -p "$LIB_DEL_PFX $YES_NOT: " DELETEPFX
		[[ "$DELETEGAME" == [YySs] ]] && read -p "$LIB_DEL_CONFIRM " CONFIRMATION
		[[ "$DELETEGAME" != [YyNnSs] ]] && invalid_func && exit 0
			if [ "$CONFIRMATION" == "$DELETE" ]; then
				rm -rf "$GAMES/$GAME_DIR"
				sed -i "/^${APPID}|/d" "$GAMES/library.conf"
					if [[ "$DELETEPFX" == [YySs] ]]; then
						[ "$PLATFORM" == "Linux" ] && rm -rf "$ROOT/linuxprefix/$GAME_DIR"
						[ "$PLATFORM" == "Windows" ] && rm -rf "$UMU/prefixes/$GAME_DIR"
					else
						[ "$PLATFORM" == "Windows" ] && echo "$LIB_PFX$UMU/prefixes/$GAME_DIR"
						[ "$PLATFORM" == "Linux" ] && echo "$LIB_PFX$ROOT/linuxprefix/$GAME_DIR"
					fi
				read -p "$ENTER_MENU"
				unset_func
				exit 0
			else
				echo "$GLOBAL_SEC"
				sleep 2
				unset_func
				exit 0
			fi
		done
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

