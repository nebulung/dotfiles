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
| `conkyrc` | Conky system monitor |
| `compton.conf` | compositor (picom reads this format) |
| `mpv.conf`, `mpd.conf`, `ncmpcpp/` | media |
| `micro/` | micro editor |
| `bin/` | small scripts |
| `fonts/` | bundled fonts |
| `.bashrc` | shell |

## Notes

- `compton.conf` is installed as picom's config; picom is compton's
  maintained successor and reads the same syntax.
- Colors are moving to the [Srcery](https://github.com/srcery-colors)
  palette.
