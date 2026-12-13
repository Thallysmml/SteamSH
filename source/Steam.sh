#!/bin/bash

SCRIPT_DIR="$(dirname "$(readlink -f "${BASH_SOURCE}")")"

source "$SCRIPT_DIR/config.sh"
source "$INSTALLER"

submenu_config(){

while true; do
unset OPTION

clear
echo -e "\033[1;36m$SUBMENU_CONFIG_CREDITS$VERSION $SUBMENU_CONFIG_CREDITS2\033[0m"
echo "$SUBMENU_CONFIG"
read -p "$CHOOSE " OPTION

case "$OPTION" in
	0)
		return
	;;
	1)
		language_func
	;;
	2)
		nickname_func
	;;
	3)
		shortcut_func
	;;
	4)	
	read -p "$MENU_UPDATER $YES_NOT: " OPTION

	if [[ "$OPTION" == [YySs] ]]; then
		curl -fsSL https://raw.githubusercontent.com/Thallysmml/SteamSH/main/installer.sh | bash
		continue
	elif [[ "$OPTION" == [Nn] ]]; then
		continue
	else
		invalid_func
		continue
	fi
	;;
	5)
		uninstaller_func
	;;
	*)
		invalid_func
		continue
	;;
esac
done
}

unset OPTION
while true; do
clear
echo "$MENU"
echo -e "SteamSH V$VERSION | $USER: \033[0;32m$USER_STEAM\033[0m"
echo "$MENU_2"
read -p "$CHOOSE " OPTION

case "$OPTION" in
	0)
		exit 0
	;;
	1)
		if [ -f "$SECOND" ]; then
			clear
			exec "$SECOND"
		else
			echo "$MENU_ERROR $SOURCE"
			read -p "$ENTER_RETRY"
		fi
	;;
	2)
		if [ -f "$THIRD" ]; then
			clear
			exec "$THIRD"
		else
			echo "$MENU_ERROR $SOURCE"
			read -p "$ENTER_RETRY"
		fi
	;;
	3)	
		if [ -f "$FOURTH" ]; then
			clear
			exec "$FOURTH"
		else
			echo "$MENU_ERROR $SOURCE"
			read -p "$ENTER_RETRY"
		fi
	;;
	4)
	submenu_config
	;;
	"$USER_STEAM")
		echo "Esse é seu nome =)"
		sleep 2
	;;
	"Lindo")
		echo "Obrigado, você tbm é lindo(a)"
		sleep 2
	;;
	"Bobão")
		echo "Você que é bobão!"
		sleep 2
	;;
	*)	invalid_func
		;;
esac

done
