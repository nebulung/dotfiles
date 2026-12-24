#!/bin/sh
# dotfiles installer — symlinks configs into place, backing up anything replaced.
# Usage: ./install.sh [openbox|pekwm|all]   (default: all)
set -eu
cd "$(dirname "$0")"
BACKUP="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
link() { # link <repo-path> <target>
    src="$PWD/$1"; dst="$2"
    [ -e "$src" ] || { echo "skip (missing): $1"; return; }
    if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then echo "ok: $dst"; return; fi
    if [ -e "$dst" ] || [ -L "$dst" ]; then
        mkdir -p "$BACKUP$(dirname "$dst")"
        mv "$dst" "$BACKUP$dst"
        echo "backed up: $dst"
    fi
    mkdir -p "$(dirname "$dst")"
    ln -s "$src" "$dst"
    echo "linked: $dst -> $1"
}
CFG="${XDG_CONFIG_HOME:-$HOME/.config}"
# shell
link .bashrc "$HOME/.bashrc"
# editors / media
link micro "$CFG/micro"
link mpv.conf "$CFG/mpv/mpv.conf"
link mpd.conf "$HOME/.mpdconf"
link ncmpcpp "$CFG/ncmpcpp"
# desktop pieces
link tint2rc "$CFG/tint2/tint2rc"
link conky.conf "$CFG/conky/conky.conf"
link picom.conf "$CFG/picom/picom.conf"
link fastfetch "$CFG/fastfetch"
# window managers
case "${1:-all}" in
  openbox|all) link openbox-otukka "$CFG/openbox" ;;
esac
case "${1:-all}" in
  pekwm|all) link pekwm "$CFG/pekwm" ;;
esac
echo "done. backups (if any) in $BACKUP"
