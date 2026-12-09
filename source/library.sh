#!/bin/bash


SOURCE="$(dirname "$(readlink -f "${BASH_SOURCE}")")"

source "$SOURCE/config.sh"
source "$SOURCE/engine.sh"


	update_conf(){
		awk -F'|' -v id="$APPID" -v name="$GAME_NAME" -v plat="$PLATFORM" -v exe="$CUSTOM_EXE" -v args="$ARGS" '
			$1 == id { print id "|" name "|" plat "|" exe "|" args; next }
			{ print }
		' "$GAMES/library.conf" > "$GAMES/library.conf.tmp" && mv "$GAMES/library.conf.tmp" "$GAMES/library.conf"
	}

	run_game(){
	
		if [ "$PLATFORM" == "Linux" ]; then
			chmod +x "$TARGET"
			CMD="\"$TARGET\""
		elif [ "$PLATFORM" == "Windows" ]; then
			[ ! -d "$UMU/prefixes/$GAME_DIR" ] && mkdir -p "$UMU/prefixes/$GAME_DIR"
			CMD="WINEDEBUG=-all WINEPREFIX=\"$UMU/prefixes/$GAME_DIR\" GAMEID=\"umu-$APPID\" STORE=\"steam\" \"$UMU/umu-run\" \"$TARGET\""
		fi

		if [[ "$ARGS" == *"%command%"* ]]; then
			FINAL_CMD="${ARGS/\%command\%/$CMD}"
		else
			FINAL_CMD="$CMD $ARGS"
		fi

		if [ "$PLATFORM" == "Linux" ]; then
			LINUX_PREFIX="$ROOT/linuxprefix/$GAME_DIR"
			GOLDBERGL_SETTINGS="$LINUX_PREFIX/data/Goldberg SteamEmu Saves/settings"
			GOLDBERGL64_SETTINGS="$LINUX_PREFIX/data/GSE Saves/settings"
			mkdir -p "$LINUX_PREFIX/data" "$LINUX_PREFIX/config" "$GOLDBERGL_SETTINGS" "$GOLDBERGL64_SETTINGS"
			
			for file in "$GOLD/name/"*; do
				if [ -f "$file" ]; then
					ln -sf "$file" "$GOLDBERGL_SETTINGS/$(basename "$file")"
					ln -sf "$file" "$GOLDBERGL64_SETTINGS/$(basename "$file")"
				fi
			done

			(
				export XDG_DATA_HOME="$LINUX_PREFIX/data"
				export XDG_CONFIG_HOME="$LINUX_PREFIX/config"
				cd "$(dirname "$TARGET")" && eval "$FINAL_CMD"
			)
		else
			GOLDBERGW_SETTINGS="$UMU/prefixes/$GAME_DIR/drive_c/users/steamuser/AppData/Roaming/Goldberg SteamEmu Saves/settings"
			GOLDBERGW64_SETTINGS="$UMU/prefixes/$GAME_DIR/drive_c/users/steamuser/AppData/Roaming/GSE Saves/settings"
			mkdir -p "$GOLDBERGW_SETTINGS" "$GOLDBERGW64_SETTINGS"
			for file in "$GOLD/name/"*; do
				if [ -f "$file" ]; then
					ln -sf "$file" "$GOLDBERGW_SETTINGS/$(basename "$file")"
					ln -sf "$file" "$GOLDBERGW64_SETTINGS/$(basename "$file")"
				fi
			done
			(cd "$(dirname "$TARGET")" && eval "$FINAL_CMD")
		fi
	}

	
	suboption_game(){
	
		if [ -d "$GAMES/$GAME_DIR" ]; then
			ARCHIVE="$(uname -m)"
			if [ "$PLATFORM" == "Linux" ]; then
				[[ "$ARCHIVE" == "x86_64" ]] && TIPO="ELF 64-bit" || TIPO="ELF 32-bit"
				TARGET=$(find "$GAMES/$GAME_DIR" -maxdepth 2 -type f -executable ! -name "*.so*" ! -name "*.dll" -printf "%s %p\n" | sort -rn | cut -d' ' -f2- | xargs -d '\n' file 2>/dev/null | grep -E "$TIPO|shell script" | head -n 1 | cut -d':' -f1)
				run_game
					
			elif [ "$PLATFORM" == "Windows" ]; then
				TARGET=$(find "$GAMES/$GAME_DIR" -maxdepth 2 -type f -iname "*.exe" \
				! -path "*/_CommonRedist/*" ! -path "*/Redist/*" \
				! -iname "*CrashHandler*" ! -iname "*launcher*" \
				! -iname "*setup*" ! -iname "*unins*" \
				-printf "%s %p\n" | sort -rn | head -n 1 | cut -d' ' -f2-)

    				run_game
			fi
		else
			echo "$LIB_ERROR $GAMES/$GAME_DIR"
			read -p "$ENTER_MENU"
			return
		fi
	
	}

	submenu_lib(){ 
	
	while true; do
	
	clear
	echo "$LIB_DECO"
	echo "$LIB_GAME $GAME_NAME"
	echo "$LIB_DECO2"
	echo "$LIB_PLAT $PLATFORM | AppID: $APPID"
	[[ -n "$CUSTOM_EXE" ]] && echo "$LIB_CUSTOM_EXE $CUSTOM_EXE" | fold -s -w 41
	[[ -n "$ARGS" ]] && echo "$LIB_ARGS $ARGS" | fold -s -w 41
	echo "$LIB_DECO2"
	echo "$LIB_SUBOPTION"
	echo "$LIB_DECO"
	read -p "$CHOOSE " OPTION
	
		case "$OPTION" in
			0)
				clear
				return
			;;
			1)	
				if [ -n "$CUSTOM_EXE" ]; then
					if [ -f "$CUSTOM_EXE" ]; then
						TARGET="$CUSTOM_EXE"
						run_game
					else
						echo "$LIB_ERROR $CUSTOM_EXE"
						read -p "$ENTER_MENU"
						continue
					fi
				else
					suboption_game
				fi
			;;
			2)	
				while true; do
				read -p "$LIB_UPD " CONFIRM
					if [[ "$CONFIRM" == [YySs] ]]; then
						unset OPTION
						submenu_upd
						break
					
					elif [[ "$CONFIRM" == [Nn] ]]; then
						break
					else
						echo "$INVALID_VALUE"
						read -p "$ENTER_MENU"
					fi
				done
			;;
			3)
				while true; do
				read -p "$LIB_DEL $GAME_NAME? $YES_NOT: " DELETEGAME
					if [[ "$DELETEGAME" == [YySs] ]]; then
						read -p "$LIB_DEL_PFX $YES_NOT: " DELETEPFX
							read -p "$LIB_DEL_CONFIRM " DELETEGAME
								if [[ "$DELETEGAME" == "$DELETE" ]]; then
									rm -rf "$GAMES/$GAME_DIR"
									sed -i "/^${APPID}|/d" "$GAMES/library.conf"
									unset DELETEGAME
										if [[ "$DELETEPFX" == [YySs] ]]; then
											if [ "$PLATFORM" == "Linux" ]; then
												rm -rf "$ROOT/linuxprefix/$GAME_DIR"
											fi
											if [ "$PLATFORM" == "Windows" ]; then
												rm -rf "$UMU/prefixes/$GAME_DIR"
											fi
										elif [[ "$DELETEPFX" == [Nn] ]]; then
											if [ "$PLATFORM" == "Windows" ]; then
												echo "$LIB_PFX$UMU/prefixes/$GAME_DIR"
											fi
											if [ "$PLATFORM" == "Linux" ]; then
												echo "$LIB_PFX$ROOT/linuxprefix/$GAME_DIR"
											fi
										fi
									unset DELETEPFX
									read -p "$ENTER_MENU"
									break
								else
									read -p "$GLOBAL_SEC"
								fi
						
					elif [[ "$DELETEGAME" == [Nn] ]]; then
						break
					
					else 
						echo "$INVALID_VALUE"
						read -p "$ENTER_RETRY"
					fi
				done
				return
			;;
			4)	
				while true; do
				unset OPTION
				read -p "$LIB_CUSTOMEXE2 $GAME_NAME? $YES_NOT: " OPTION
					if [[ "$OPTION" == [YySs] ]]; then
						unset OPTION
						read -p "$LIB_CUSTOMEXE " OPTION
							if [[ "$OPTION" == "$CUSTOM_EXEDEL" ]]; then
								unset CUSTOM_EXE
								update_conf
								break
							elif [[ "$OPTION" == "$CUSTOM_EXENEW" ]]; then
								unset CUSTOM_EXE
								read -p "$LIB_CUSTOMEXE3 " CUSTOM_EXE
								update_conf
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
			5)	
				while true; do
					unset OPTION
					read -p "$LIB_ARGSNEW $YES_NOT " OPTION
						if [[ "$OPTION" == [YySs] ]]; then
							echo "$LIB_ARGSHINT"
							read -p "$LIB_ARGSALERT: " ARGS
							update_conf
							break
						elif [[ "$OPTION" == [Nn] ]]; then
							break
						else
							echo "$INVALID_VALUE"
							read -p "$ENTER_RETRY"
							continue
						fi
				done
				continue
			;;
			*)
				echo "$INVALID_VALUE"
				read -p "$ENTER_RETRY"
				clear
				continue
		esac
		
		done
	
	}

if [[ "${BASH_SOURCE}" == "${0}" ]]; then
while true; do

clear
echo "$LIB_DECO"
echo "$LIB_NAME"
echo "$LIB_DECO"

SORTED_LIB=$(grep '^[0-9]' "$GAMES/library.conf" | sort -t'|' -k2,2f)
	if [ -z "$SORTED_LIB" ]; then
		echo "$LIB_NONE"
	else
		echo "$SORTED_LIB" | cut -d'|' -f2 | nl -w1 -s '- '
	fi

echo "$LIB_BACKTO"
echo "$LIB_DECO"

read -p "$CHOOSE " OPTION

case "$OPTION" in
	0)
		clear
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
		
		submenu_lib
		continue
	;;
esac

done
fi
