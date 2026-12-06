# deepwoken-grub-menu

A GRUB theme that copies Deepwoken's character-select screen. Each OS is a card in the same spot and size as a character card, with the OS logo where the avatar was.

Designed for **1920x1080**. Positions were measured from a 1920x1080 screenshot of the game.

## Install

```bash
git clone https://github.com/kant-sompong/deepwoken-grub-menu
cd deepwoken-grub-menu
sudo ./install.sh
```

The script copies the theme to `/boot/grub/themes/deepwoken`, sets `GRUB_THEME` and `GRUB_GFXMODE` in `/etc/default/grub` (backup saved as `.bak`), and regenerates the config.

## Fonts

`deepwoken/robotoslab_16.pf2` is Roboto Slab Regular converted with `grub-mkfont`. Roboto Slab is Apache 2.0.

## What is baked into `background.png`

The title, left menu, update-log panel and sort bar are cut from the screenshot and blended onto the scene. They are decoration only; GRUB cannot make them clickable. Only the cards on the right are real menu entries.

## Icons

Menu entries pick their icon from `--class`. Real logos live in `deepwoken/icons/` as 72x72 PNGs with transparency (the size `theme.txt` asks for), each next to its SVG source:

`arch` · `artix` · `bazzite` · `cachyos` · `debian` · `fedora` · `gentoo` · `gnu-linux` (Tux) · `linuxmint` · `redhat` · `ubuntu` · `void` · `windows` · `zorin` — plus the `unknown.png` fallback.

GRUB takes the class from `GRUB_DISTRIBUTOR` (first word, lowercased, non-alphanumerics turned into `_`), so the file name has to match it: Arch boots as `arch.png`, Linux Mint as `linuxmint.png`, Debian as `debian.png`. Add `<name>.png` for another distro, or point an entry at an existing icon with `--class`.

To regenerate a PNG from its SVG:

```bash
rsvg-convert -w 72 -h 72 -o deepwoken/icons/arch.png deepwoken/icons/archlinux.svg
```

## Known differences from the game

- GRUB draws one text line per entry, so the card shows the OS name only. The game's four text rows, letter tab and edit/pin buttons exist only in the Penpot mockup.
- One column only. GRUB's `boot_menu` cannot lay out a 3-column grid.
- No animations or hover states.
- The selected-card style is a guess (brighter border and fill). The screenshot did not show a hover or selected state.

## Test without rebooting

```bash
grub2-theme-preview deepwoken/
```
or boot a VM.
