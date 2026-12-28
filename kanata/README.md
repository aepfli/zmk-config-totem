# Kanata: the Totem layout on a laptop keyboard

[Kanata](https://github.com/jtroo/kanata) brings the core of this layout to the built-in keyboard of my Framework laptop.
It only grabs the internal keyboard (`linux-dev` in `kanata.kbd`), so the Totem and Dasbob keep working through ZMK without double processing.
Removing that line would make kanata grab every keyboard, including the Totem.

## What is mirrored

- Home row mods (GACS) with the opposite-hand trigger, like the positional hold-taps in `config/base.keymap`.
- Combos from `config/combos.dtsi` (as on `master` since #7): F+J caps word, X+C copy, C+V paste (Omarchy's universal Super+C / Super+V, so they work in terminals too), X+C+V Omarchy clipboard manager, Z+X+C cut (Super+X), Z+X undo, V+B redo, Q+W Esc, U+I and O+' Enter, S+D+F and J+K+L Enter, and on the coding layer X+C `<` and C+V `>`.
- Thumb keys as on the Totem: left Alt is Tab (hold: nav layer), Space is Space (hold: writing symbols), right Alt is Backspace (hold: coding symbols), right Ctrl holds the number layer (tap: number layer for the next key).
- Nav layer: Omarchy window keys (close, float, scratchpad, fullscreen), Alt+Tab window switcher, workspaces 1-5 (hold: move the window there), sticky mods, arrows with hold for home/end/top/bottom, Backspace/Delete with hold for a whole word; right Alt opens the Omarchy menu, right Ctrl the app launcher.
- Number layer: numpad on the left hand (`:` 7 8 9 `*`, 4 5 6 `+`, 1 2 3), left Alt is 0, Space is `.`, sticky mods on the right home row. Shift turns `*` into `/` and `+` into `-`.
- Base layer tweaks: `'` sits where P was, P moves to the right pinky home key (with the GUI home row mod).
- Shifted punctuation: shift `,` gives `;`, shift `.` gives `:`, `?` with shift gives `!`, ctrl+shift on `,` and `.` gives `<` and `>`, ctrl on `'` gives a backtick.

The laptop has a single space bar and no thumb cluster, so left Alt, Space, right Alt and right Ctrl act as the Totem's thumb keys.
The right hand sits one key further right ("wide mod"): the right index finger rests on the key labelled K, so the keys labelled Y, H and N form an empty middle column, like on a split keyboard. The key labels on the right side no longer match what they type; the combos are defined on physical keys and follow the shift. The number row follows too: the key labelled 6 is empty, the keys labelled 7, 8, 9, 0, - and = type 6, 7, 8, 9, 0 and -, and = moves onto the Backspace key.
The physical Shift, Enter and Backspace keys are disabled on purpose, to build the habit: Shift comes from the F/J home row mods, Enter from the combos, Backspace from tapping right Alt.
Num word, the function and IDEA layers, double-tap on the workspace keys and the Shift+Space morph are not ported yet.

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

## Guest mode and keymap

`kanata-toggle` is bound to Super+Shift+K.
A tap switches between my layout and a plain keyboard by stopping or starting the kanata service, and shows the Omarchy OSD.
Holding it shows the keymap (`keymap.svg`, drawn from `keymap.yaml`) until the keys are released.

```lua
o.bind_hold("SUPER + SHIFT + K",
  "Toggle my keyboard layout (hold: show keymap)", "~/.local/bin/kanata-toggle press",
  "Release keyboard layout key", "~/.local/bin/kanata-toggle release")
```

Redraw the keymap after changing `keymap.yaml`: `uvx --from keymap-drawer keymap draw kanata/keymap.yaml > kanata/keymap.svg`.

`install.sh` symlinks the script to `~/.local/bin/kanata-toggle`.
Kanata starts again at the next login, so guest mode never sticks.

## Day to day

- Reload after editing: `systemctl --user restart kanata`
- Validate a change: `kanata --cfg kanata/kanata.kbd --check`
- Emergency exit: left Ctrl + Space + Esc
