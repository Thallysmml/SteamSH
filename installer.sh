#!/bin/bash

installer_func(){ local MAIN DEP_MAIN MAIN_PREFIXES MAIN_GAMES MAIN_CONFIGPATH MAIN_LINUXPREFIX DEP_PREFIXES DEP_GAMES DEP_CONFIGPATH DEP_LINUXPREFIX VERSION RELEASE_DATA URL

MAIN="$HOME/Games/SteamSH"
DEP_MAIN="$HOME/Games/SteamSH_deprecated"

MAIN_PREFIXES="$HOME/Games/SteamSH/wineprefix/umu/prefixes"
MAIN_GAMES="$HOME/Games/SteamSH/library"
MAIN_CONFIGPATH="$HOME/Games/SteamSH/source/TXT/configpath.conf"
MAIN_LINUXPREFIX="$HOME/Games/SteamSH/linuxprefix"

DEP_PREFIXES="$HOME/Games/SteamSH_deprecated/wineprefix/umu/prefixes"
DEP_GAMES="$HOME/Games/SteamSH_deprecated/library"
DEP_CONFIGPATH="$HOME/Games/SteamSH_deprecated/source/TXT/configpath.conf"
DEP_LINUXPREFIX="$HOME/Games/SteamSH_deprecated/linuxprefix"

RELEASE_DATA="$(curl -s "https://api.github.com/repos/Thallysmml/SteamSH/releases/latest")"
URL="$(echo "$RELEASE_DATA" | grep '"tarball_url":' | cut -d '"' -f 4)"
VERSION="$(echo "$RELEASE_DATA" | grep '"tag_name":' | cut -d '"' -f 4 | tr -d 'Vv')"

	curl -L "$URL" -o steamsh.tar.gz
		
	if [ ! -s "steamsh.tar.gz" ]; then
		echo "Download failed! Check your internet connection."
		rm -f steamsh.tar.gz
		exit 5
	fi
	
	if [ -d "$HOME/Games/SteamSH" ]; then
		if [ -d "$MAIN_GAMES" ] && [ -d "$MAIN_PREFIXES" ] && [ -f "$MAIN_CONFIGPATH" ] && { ! grep -q '^VERSION=' 	"$MAIN_CONFIGPATH" || [ -d "$MAIN_LINUXPREFIX" ]; }; then
			mv "$MAIN" "$DEP_MAIN"
			mkdir -p "$MAIN"
			tar -xzf steamsh.tar.gz -C "$HOME/Games/SteamSH" --strip-components=1

			rm -rf "$MAIN_PREFIXES"
			mv "$DEP_PREFIXES" "$MAIN_PREFIXES"
			rm -rf "$MAIN_GAMES"
			mv "$DEP_GAMES" "$MAIN_GAMES"
			rm -rf "$MAIN_CONFIGPATH"
			mv "$DEP_CONFIGPATH" "$MAIN_CONFIGPATH"

				if [ -d "$DEP_LINUXPREFIX" ]; then
					rm -rf "$MAIN_LINUXPREFIX"
					mv "$DEP_LINUXPREFIX" "$MAIN_LINUXPREFIX"
				fi

			rm -rf steamsh.tar.gz
			rm -rf "$DEP_MAIN"
			[ ! -d "$HOME/.local/bin" ] && mkdir -p "$HOME/.local/bin"
			ln -sf "$HOME/Games/SteamSH/ini.sh" "$HOME/.local/bin/steamsh"
			chmod +x "$HOME/Games/SteamSH/ini.sh"
		else
			rm -f steamsh.tar.gz
			echo "Something went wrong, try to make a clean install"
			exit 1
		fi
	else
		mkdir -p "$HOME/Games/SteamSH"
		tar -xzf steamsh.tar.gz -C "$HOME/Games/SteamSH" --strip-components=1
		[ ! -d "$HOME/.local/bin" ] && mkdir -p "$HOME/.local/bin"
		ln -sf "$HOME/Games/SteamSH/ini.sh" "$HOME/.local/bin/steamsh"
		rm -rf steamsh.tar.gz
		chmod +x "$HOME/Games/SteamSH/ini.sh"
	fi
		if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
			for rc in "$HOME/.bashrc" "$HOME/.zshrc"; do
				if [ -f "$rc" ] && ! grep -q '\.local/bin' "$rc"; then
					printf '\nexport PATH="$HOME/.local/bin:$PATH"\n' >> "$rc"
				fi
			done
		fi
		sed -i "s|^VERSION=.*|VERSION=\"$VERSION\"|" "$MAIN_CONFIGPATH"
		grep -q '^VERSION=' "$MAIN_CONFIGPATH" || printf '\nVERSION="%s"\n' "$VERSION" >> "$MAIN_CONFIGPATH"
	exec "$HOME/Games/SteamSH/ini.sh" < /dev/tty
}

[[ -z "${BASH_SOURCE[0]}" || "${BASH_SOURCE[0]}" == "${0}" ]] && installer_func


