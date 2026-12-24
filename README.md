# dotfiles

Linux dotfiles, kept alive: Openbox and PekWM setups with tint2, Conky,
picom, mpv, mpd/ncmpcpp, and micro. Originally assembled in the
BunsenLabs era; maintained since.

## Install

```sh
git clone https://github.com/nebulung/dotfiles
cd dotfiles
./install.sh          # everything
./install.sh openbox  # or just one window manager
./install.sh pekwm
```

The installer symlinks configs into `~/.config` (and `~/.bashrc`,
`~/.mpdconf`), backing up anything it replaces to
`~/.dotfiles-backup/<timestamp>/`. Nothing is overwritten silently.

## What's here

| Path | What |
|---|---|
| `openbox-otukka/` | Openbox config and theme |
| `pekwm/` | PekWM config and theme |
| `tint2rc` | tint2 panel |
| `conky.conf` | Conky system monitor (Lua syntax) |
| `picom.conf` | compositor |
| `fastfetch/` | system summary (neofetch successor) |
| `mpv.conf`, `mpd.conf`, `ncmpcpp/` | media |
| `micro/` | micro editor |
| `bin/` | small scripts |
| `fonts/` | bundled fonts |
| `.bashrc` | shell |

## Notes

- compton and neofetch configs were retired in favor of picom and
  fastfetch, their maintained successors.
- Colors are moving to the [Srcery](https://github.com/srcery-colors)
  palette.
