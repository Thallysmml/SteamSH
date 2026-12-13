#!/bin/bash

SOURCE="$(dirname "$(readlink -f "${BASH_SOURCE}")")"
source "$SOURCE/TXT/configpath.conf"

#LINGUAGEM

if [ -z "$LANGUAGE" ]; then
	LANGUAGE="${LANG%%_*}"
fi
	case "$LANGUAGE" in
		pt)
		source "$SOURCE/TXT/pt.lang"
		;;
		es)
		source "$SOURCE/TXT/esp.lang"
		;;
		*)
		source "$SOURCE/TXT/eng.lang"
		;;

	esac

#BIBLIOTECA DE VARIÁVEIS

ROOT="$(dirname "$SOURCE")/"
INSTALLER="$(dirname "$SOURCE")/installer.sh"
INI="$(dirname "$SOURCE")/ini.sh"
FIRST="$SOURCE/Steam.sh"
SECOND="$SOURCE/downloader.sh"
FOURTH="$SOURCE/mods.sh"
THIRD="$SOURCE/library.sh"
FIFTH="$SOURCE/cli.sh"
GOLD="$(dirname "$SOURCE")/goldberg"
UMU="$(dirname "$SOURCE")/wineprefix/umu"
GAMES="$(dirname "$SOURCE")/library"

invalid_func(){
		echo "$INVALID_VALUE"
		read -p "$ENTER_RETRY"
}

lib_print(){
	SORTED_LIB=$(grep '^[0-9]' "$GAMES/library.conf" | sort -t'|' -k2,2f)
		if [ -z "$SORTED_LIB" ]; then
			echo "$LIB_NONE"
		else
			echo "$SORTED_LIB" | cut -d'|' -f2 | nl -w1 -s '- '
		fi
}
game_selection(){
		LINE=$(echo "$SORTED_LIB" | sed -n "${OPTION}p")
		
			if [ -z "$LINE" ]; then
				invalid_func
				continue
			fi
		
		APPID=$(echo "$LINE" | cut -d'|' -f1)
		GAME_NAME=$(echo "$LINE" | cut -d'|' -f2)
		PLATFORM=$(echo "$LINE" | cut -d'|' -f3)
		CUSTOM_EXE=$(echo "$LINE" | cut -d'|' -f4)
		ARGS=$(echo "$LINE" | cut -d'|' -f5)
		GAME_DIR="$(echo "$GAME_NAME" | tr -d ':/\\*?"<>|&')"
}
language_func(){

while true; do
clear

	echo "        Language selection"
	echo "==================================="
	echo "1- English"
	echo "2- Português"
	echo "3- Español"
	echo "4- System Default"
	[ -n "$USER_STEAM" ] && echo "0- $BACK_TO_MENU"
	echo "==================================="
	read -p "Select a language to start: " OPTION

	case "$OPTION" in
		0)
			if [ -z "$USER_STEAM" ]; then
				LANGUAGE="${LANG%%_*}"
				echo "$INVALID_VALUE"
				read -p "$ENTER_RETRY"
				unset LANGUAGE
				continue
			else
				return
			fi
		;;
		1)
		echo "Do you really want ENGLISH?"
		read -rsn1 -p "Press ENTER to continue or Q to go back... " KEY

			if [[ "$KEY" == "q" || "$KEY" == "Q" ]]; then
			continue
			fi
	
		LANGUAGE="en"
		
		sed -i "s|^LANGUAGE=.*|LANGUAGE=\"$LANGUAGE\"|" "$SOURCE/TXT/configpath.conf"
		
		break
		
		;;
	
		2)
		echo "Você realmente quer PORTUGUÊS?"
		read -rsn1 -p "Pressione ENTER para continuar ou Q para voltar... " KEY

			if [[ "$KEY" == "q" || "$KEY" == "Q" ]]; then
			continue
			fi
	
		LANGUAGE="pt"
		
		sed -i "s|^LANGUAGE=.*|LANGUAGE=\"$LANGUAGE\"|" "$SOURCE/TXT/configpath.conf"
		
		break
		
		;;
	
		3)
		echo "¿Realmente quieres ESPAÑOL?"
		read -rsn1 -p "Presiona ENTER para continuar o Q para volver... " KEY

			if [[ "$KEY" == "q" || "$KEY" == "Q" ]]; then
    			continue
			fi
		
		LANGUAGE="es"
		
		sed -i "s|^LANGUAGE=.*|LANGUAGE=\"$LANGUAGE\"|" "$SOURCE/TXT/configpath.conf"
		
		break
		
		;;
	
		4)
		LANGUAGE="${LANG%%_*}"
		case "$LANGUAGE" in
			pt) source "$SOURCE/TXT/pt.lang" ;;
			es) source "$SOURCE/TXT/esp.lang" ;;
			*)  source "$SOURCE/TXT/eng.lang" ;;
		esac
		echo "$DEFAULT_INI $LANGUAGE"

		read -rsn1 -p "$DEFAULT_INI2 " KEY
			
			if [[ "$KEY" == "q" || "$KEY" == "Q" ]]; then
			unset LANGUAGE
			continue
			fi
			
		sed -i "s|^LANGUAGE=.*|LANGUAGE=\"$LANGUAGE\"|" "$SOURCE/TXT/configpath.conf"
		
		break
		
		;;
		*)
		unset LANGUAGE
		LANGUAGE="${LANG%%_*}"
		source "$SOURCE/config.sh"
		echo "$INVALID_VALUE"
			read -p "$ENTER_RETRY"
			unset LANGUAGE
			continue
		;;
	esac

done

echo ""

source "$SOURCE/config.sh"

}

shortcut_func(){ 

DESKTOP_ARC="[Desktop Entry]
Type=Application
Name=SteamSH
Comment=Lightweight terminal SteamCMD launcher
Exec=\"$INI\"
Icon=$SOURCE/TXT/icon.png
Terminal=true
Categories=Game;"

while true; do

	if [ ! -f "$HOME/.local/share/applications/steamsh.desktop" ]; then
		unset OPTION
		echo ""
		read -p "$DESKTOP_INI $YES_NOT: " OPTION
			if [[ "$OPTION" == [YySs] ]]; then
				printf "%s\n" "$DESKTOP_ARC" > "$HOME/.local/share/applications/steamsh.desktop"
				chmod +x "$HOME/.local/share/applications/steamsh.desktop"
				break
			elif [[ "$OPTION" == [Nn] ]]; then
				break
			else
				echo "$INVALID_VALUE"
				read -p "$ENTER_RETRY"
				continue
			fi
	else
		unset OPTION
		echo ""
		read -p "$DESKTOP_INI_DELETE $YES_NOT: " OPTION
			if [[ "$OPTION" == [YySs] ]]; then
				rm -rf "$HOME/.local/share/applications/steamsh.desktop"
				break
			elif [[ "$OPTION" == [Nn] ]]; then
				break
			else
				echo "$INVALID_VALUE"
				read -p "$ENTER_RETRY"
				continue
			fi
	fi

done

while true; do
	DESKTOP_DIR=$(xdg-user-dir DESKTOP)
	if [ ! -f "$DESKTOP_DIR/steamsh.desktop" ]; then
		unset OPTION
		read -p "$DESKTOP_INI2 $YES_NOT: " OPTION
			if [[ "$OPTION" == [YySs] ]]; then
				printf "%s\n" "$DESKTOP_ARC" > "$DESKTOP_DIR/steamsh.desktop"
				chmod +x "$DESKTOP_DIR/steamsh.desktop"
				gio set "$DESKTOP_DIR/steamsh.desktop" metadata::trusted true 2>/dev/null
				break
			elif [[ "$OPTION" == [Nn] ]]; then
				break
			else
				echo "$INVALID_VALUE"
				read -p "$ENTER_RETRY"
				continue
			fi
	else
		unset OPTION
		echo ""
		read -p "$DESKTOP_INI_DELETE2 $YES_NOT: " OPTION
			if [[ "$OPTION" == [YySs] ]]; then
				rm -rf "$DESKTOP_DIR/steamsh.desktop"
				break
			elif [[ "$OPTION" == [Nn] ]]; then
				break
			else
				echo "$INVALID_VALUE"
				read -p "$ENTER_RETRY"
				continue
			fi
	fi
done

}

nickname_func(){ unset OPTION

#NICKNAME

while true; do
	
	echo ""
	read -p "$USERNAME_INI " USER_STEAM
	read -p "$USERCONFIRMATION_INI $USER_STEAM? $YES_NOT: " OPTION
	
		if [[ "$OPTION" == [YySs] ]]; then
			sed -i "s|^USER_STEAM=.*|USER_STEAM=\"$USER_STEAM\"|" "$SOURCE/TXT/configpath.conf"
			mkdir -p "$GOLD/name"
			printf "%s" "$USER_STEAM" > "$GOLD/name/account_name.txt"
			printf '[user::general]\naccount_name=%s\n' "${USER_STEAM:-gse orca}" > "$GOLD/name/configs.user.ini"
			break
			
		elif [[ "$OPTION" == [Nn] ]]; then
			continue
		else
			echo "$INVALID_VALUE"
			read -p "$ENTER"
			continue
		fi

done

clear
}

uninstaller_func(){

dry_func(){

while true; do
	read -p "$MENU_UNI_CONFIRM $YES_NOT: " OPTION
		if [[ "$OPTION" == [YySs] ]]; then
			read -p "$MENU_UNI_CONFIRM2 " REMOVE
				if [[ "$REMOVE" == "$DELETE" ]]; then
					REMOVE="true"
					return
				else 
					REMOVE="false"
					echo "$GLOBAL_SEC"
					sleep 2
					return
				fi
		elif [[ "$OPTION" == [Nn] ]]; then
			return
		else
			echo "$INVALID_VALUE"
			read -p "$ENTER_RETRY"
			continue
		fi
done
}

while true; do
clear
unset REMOVE
unset OPTION
echo "$MENU_UNI"
read -p "$CHOOSE " OPTION

case "$OPTION" in
	0)
		return
	;;
	1)
		unset OPTION
		echo ""
		echo "$MENU_UNI_NOTE"
		
		dry_func
		
		if [[ "$REMOVE" == "true" ]]; then
			rm -f "$HOME/.local/bin/steamsh" "$HOME/.local/share/applications/steamsh.desktop" "$(xdg-user-dir DESKTOP)/steamsh.desktop"
			rm -rf "$SOURCE" "$GOLD" "$INI" "$INSTALLER" "$ROOT/readme.md" "$ROOT/LICENSE.goldberg" "$ROOT/LICENSE.umu"
			rm -f "$UMU/umu-run" "$UMU/umu_run.py"
			echo "Foi bom enquanto durou..."
			exit 2
		else
			continue
		fi
	;;
	2)
		unset OPTION
		echo ""
		echo "$MENU_UNI_NOTE2"
		
		dry_func
		
		
		if [[ "$REMOVE" == "true" ]]; then
			read -p "$MENU_UNI_CONFIRM_EXTRA: " NAME
			if [[ "$NAME" == "$USER_STEAM" ]]; then
				rm -f "$HOME/.local/bin/steamsh" "$HOME/.local/share/applications/steamsh.desktop" "$(xdg-user-dir DESKTOP)/steamsh.desktop"
				rm -rf "$ROOT"
				echo "Foi bom enquanto durou..."
				exit 2
			else
				echo "$GLOBAL_SEC"
				sleep 2
				continue
			fi
		else
			continue
		fi
	;;
	3)
		unset OPTION
		echo ""
		echo "$MENU_UNI_NOTE3"
		
		dry_func
		
		if [[ "$REMOVE" == "true" ]]; then
			rm -rf "$GAMES"/* "$UMU/prefixes"/* "$ROOT/linuxprefix"/*
			touch "$GAMES/library.conf"
		else
			continue
		fi
	;;
	*)
		echo "$INVALID_VALUE"
		read -p "$ENTER_RETRY"
		continue
	;;
esac
done

}
