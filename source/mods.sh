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
				invalid_func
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
						invalid_func
						continue
					fi
			elif [[ "$OPTION" == [Nn] ]]; then
				break
			else
				invalid_func
				continue
			fi
	done
	;;
	*)
		invalid_func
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
lib_print
echo "$MODS_MENU2"

read -p "$CHOOSE " OPTION

case "$OPTION" in
	0)
		exec "$FIRST"
	;;
	""|*[!0-9]*)
		invalid_func
		continue
	;;
	*)
			game_selection
			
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
						invalid_func
						continue
					fi
				done
			fi
		continue
	;;
esac
done

