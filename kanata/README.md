# Kanata: the Totem layout on a laptop keyboard

[Kanata](https://github.com/jtroo/kanata) brings the core of this layout to the built-in keyboard of my Framework laptop.
It only grabs the internal keyboard (`linux-dev` in `kanata.kbd`), so the Totem and Dasbob keep working through ZMK without double processing.
Removing that line would make kanata grab every keyboard, including the Totem.

## What is mirrored

- Home row mods (GACS) with the opposite-hand trigger, like the positional hold-taps in `config/base.keymap`.
- Combos from `config/combos.dtsi`: F+J caps word, X+C copy/cut, C+V paste, Z+X undo, V+B redo.
- Both symbol layers: hold left Alt for the writing layer, right Alt for the coding layer.

The laptop has a single space bar and no thumb cluster, so the Alt keys act as the thumb layer keys.
Mod-morph alternates (for example `,` to `;` with shift) are not ported yet.

## Install (Arch / Omarchy)

```sh
./kanata/install.sh
```

The script installs `kanata-bin` from the AUR, adds the user to the `input` and `uinput` groups, adds a udev rule for `/dev/uinput`, symlinks `kanata.kbd` and copies `kanata.service` into `~/.config`, and enables the user service.
Log out and back in afterwards so the group change applies.

To start right away without logging out, grant the current session access until the next reboot:

```sh
sudo setfacl -m u:$USER:rw /dev/uinput /dev/input/by-path/platform-i8042-serio-0-event-kbd
systemctl --user restart kanata
```

## Day to day

- Reload after editing: `systemctl --user restart kanata`
- Validate a change: `kanata --cfg kanata/kanata.kbd --check`
- Emergency exit: left Ctrl + Space + Esc
