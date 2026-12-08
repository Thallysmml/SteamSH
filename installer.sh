#!/bin/bash

installer_func(){

MAIN="$HOME/Games/SteamSH"
DEP_MAIN="$HOME/Games/SteamSH_deprecated"

MAIN_PREFIXES="$HOME/Games/SteamSH/wineprefix/umu/prefixes"
MAIN_GAMES="$HOME/Games/SteamSH/library"
MAIN_CONFIGPATH="$HOME/Games/SteamSH/source/TXT/configpath.conf"

DEP_PREFIXES="$HOME/Games/SteamSH_deprecated/wineprefix/umu/prefixes"
DEP_GAMES="$HOME/Games/SteamSH_deprecated/library"
DEP_CONFIGPATH="$HOME/Games/SteamSH_deprecated/source/TXT/configpath.conf"

		URL="$(curl -s "https://api.github.com/repos/Thallysmml/SteamSH/releases/latest" | grep '"tarball_url":' | cut -d '"' -f 4)"
		curl -L "$URL" -o steamsh.tar.gz
		[ ! -d "$HOME/.local/bin" ] && mkdir -p "$HOME/.local/bin"
		
		if [ ! -s "steamsh.tar.gz" ]; then
			echo "Download failed! Check your internet connection."
			rm -f steamsh.tar.gz
			exit 5
		fi
		
		if [ -d "$HOME/Games/SteamSH" ]; then
			mv "$MAIN" "$DEP_MAIN"
			mkdir -p "$MAIN"
			tar -xzf steamsh.tar.gz -C $HOME/Games/SteamSH --strip-components=1
			if [ -d "$DEP_GAMES" ] && [ -d "$DEP_PREFIXES" ] && [ -f $DEP_CONFIGPATH ]; then
				rm -rf "$MAIN_PREFIXES"
				mv "$DEP_PREFIXES" "$MAIN_PREFIXES"
				rm -rf "$MAIN_GAMES"
				mv "$DEP_GAMES" "$MAIN_GAMES"
				rm -rf "$MAIN_CONFIGPATH"
				mv "$DEP_CONFIGPATH" "$MAIN_CONFIGPATH"
				rm -rf steamsh.tar.gz
				rm -rf "$HOME/Games/SteamSH_deprecated"
				ln -sf "$HOME/Games/SteamSH/ini.sh" "$HOME/.local/bin/steamsh"
				chmod +x "$HOME/Games/SteamSH/ini.sh"
			else
				echo "Something went wrong, try to make a clean install"
			fi
		else
				mkdir -p "$HOME/Games/SteamSH"
				tar -xzf steamsh.tar.gz -C $HOME/Games/SteamSH --strip-components=1
				ln -sf "$HOME/Games/SteamSH/ini.sh" "$HOME/.local/bin/steamsh"
				rm -rf steamsh.tar.gz
				chmod +x "$HOME/Games/SteamSH/ini.sh"
		fi
		
		exec "$HOME/Games/SteamSH/ini.sh" < /dev/tty
}

[[ -z "${BASH_SOURCE[0]}" || "${BASH_SOURCE[0]}" == "${0}" ]] && installer_func


