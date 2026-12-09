#!/bin/bash

submenu_mods(){

MODS_DIR="$(dirname "$(find "$GAMES/$GAME_DIR" \( -name "steam_api*.dll" -o -name "libsteam_api.so" \) -print -quit)")"

[[ ! -d "$MODS_DIR/steam_settings/mods" ]] && mkdir -p "$MODS_DIR/steam_settings/mods"

while true; do
clear
unset OPTION
echo "$MODS_SUBMENU $GAME_NAME"
echo "$MODS_SUBMENU2"
read -p "$CHOOSE " OPTION

case "$OPTION" in
	0)
	return
	;;
	1)
	while true; do
		read -p "$MODS_APPIDS " MODS
			if [[ -z "$MODS" || ! "$MODS" =~ ^[0-9\ ]+$ ]]; then
				echo "$INVALID_VALUE"
				read -p "$ENTER_RETRY"
				continue
			else
				ARGS=""
				for ID in $MODS; do
					ARGS="$ARGS +workshop_download_item $APPID $ID"
				done
	
    				steamcmd +force_install_dir "$MODS_DIR/steam_settings/mods" +login "$USER_STEAM" $ARGS +quit
    					
    					if [ $? -eq 0 ]; then
    						echo "$MODS_SUCCESS"
    						mv "$MODS_DIR/steam_settings/mods/steamapps/workshop/content/$APPID"/* "$MODS_DIR/steam_settings/mods/" 2>/dev/null
						rm -rf "$MODS_DIR/steam_settings/mods/steamapps"
						read -p "$ENTER_MENU"
						break
    					else
    						echo "$MODS_ERROR"
    						read -p "$ENTER_MENU"
    						break
    					fi
			fi
	done
	;;
	2)
	while true; do
		unset DELETE
		unset OPTION
		echo "$MODS_DEL_CONFIRM $MODS_DIR/steam_settings/mods"
		read -p "$MODS_DEL_CONFIRM2 $YES_NOT: " OPTION
			if [[ "$OPTION" == [YySs] ]]; then
				read -p "$MODS_DEL_CONFIRM3 " DELETE
					if [[ "$DELETE" == "$DELETEMODS" ]]; then
						rm -rf "$MODS_DIR/steam_settings/mods"
						break
					else
						echo "$INVALID_VALUE"
						read -p "$ENTER_RETRY"
						continue
					fi
			elif [[ "$OPTION" == [Nn] ]]; then
				break
			else
				echo "$INVALID_VALUE"
				read -p "$ENTER_RETRY"
				continue
			fi
	done
	;;
	*)
		echo "$INVALID_VALUE"
		read -p "$ENTER_MENU"
		continue
	;;
esac
done
}

SCRIPT_DIR="$(dirname "$(readlink -f "${BASH_SOURCE}")")"

source "$SCRIPT_DIR/config.sh"
source "$SCRIPT_DIR/engine.sh"

while true; do
clear

echo "$MODS_MENU"
SORTED_LIB=$(grep '^[0-9]' "$GAMES/library.conf" | sort -t'|' -k2,2f)
	if [ -z "$SORTED_LIB" ]; then
		echo "$LIB_NONE"
	else
		echo "$SORTED_LIB" | cut -d'|' -f2 | nl -w1 -s '- '
	fi
echo "$MODS_MENU2"

read -p "$CHOOSE " OPTION

case "$OPTION" in
	0)
		exec "$FIRST"
	;;
	""|*[!0-9]*)
		echo "$INVALID_VALUE"
		read -p "$ENTER_RETRY"
		continue
	;;
	*)
		LINE=$(echo "$SORTED_LIB" | sed -n "${OPTION}p")
		
			if [ -z "$LINE" ]; then
				echo "$INVALID_VALUE"
				read -p "$ENTER_RETRY"
				continue
			fi
		
		APPID=$(echo "$LINE" | cut -d'|' -f1)
		GAME_NAME=$(echo "$LINE" | cut -d'|' -f2)
		PLATFORM=$(echo "$LINE" | cut -d'|' -f3)
		CUSTOM_EXE=$(echo "$LINE" | cut -d'|' -f4)
		ARGS=$(echo "$LINE" | cut -d'|' -f5)
		GAME_DIR="$(echo "$GAME_NAME" | tr -d ':/\\*?"<>|&')"
			
			if find "$GAMES/$GAME_DIR" -name "*.bak" | grep -q .; then
				submenu_mods
			else	
				while true; do
					unset OPTION
					echo "$MODS_GOLDFALSE"
				read -p "$MODS_GOLDOPT $GAME_NAME? $YES_NOT: " OPTION
					if [[ "$OPTION" == [YySs] ]]; then
						suboption_goldberg2
						submenu_mods
						break
					elif [[ "$OPTION" == [Nn] ]]; then
						echo "$MODS_GOLDREJ $GAME_NAME"
						read -p "$ENTER_MENU"
						break
					else
						echo "$INVALID_VALUE"
						read -p "$ENTER_RETRY"
						continue
					fi
				done
			fi
		continue
	;;
esac
done

