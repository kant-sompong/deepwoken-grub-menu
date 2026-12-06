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

Menu entries pick their icon from `--class`. Files in `deepwoken/icons/` are placeholders (colored circle with an initial, 72x72). Replace them with real logos using the same names: `arch.png`, `windows.png`, `ubuntu.png`, `gnu-linux.png`, `unknown.png`.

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
