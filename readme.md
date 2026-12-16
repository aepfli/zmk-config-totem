
# My ZMK config

![my layout](/keymap-drawer/totem.svg)

The drawings are generated automatically with [keymap-drawer](https://github.com/caksoylar/keymap-drawer) on every push to master.

## General considerations

I took a lot of inspiration from existing configurations like [Miryoku](https://github.com/manna-harbour/miryoku_zmk), [sunaku glove80](https://sunaku.github.io/moergo-glove80-keyboard.html) and many others.

I tried to stick to Miryoku's opposite site layer feature to reduce complications.

But I was intrigued by auto-shift, rather than pressing shift for caps, therefor i do have an auto-shifted layer, which can be toggled.
Generally, this might lead to a lower type speed, but I think it adds a little bit more comfort.

So far, I have not found a nice configuration to use auto-shift in a nice way with home row mods, which is still on my to-do list.

## Sym layers

I decided to have two separate symbol layers.
One for typing and one for coding. In my opinion, the two vary heavily in the most used keys, and therefore I thought it makes sense to utilize the home row differently.

### Programming specific

Furthermore, I wanted to make developing and reaching symbols for development easier and more intuitive.
I wanted to create a more rolling motion from outward to inward, also like sunaku explains, but due to the limited space, I can not match all his constraints.

> **Note** I am still exploring the coding part, and this might be subject to be changed.

## Dongles

The TOTEM halves work with either of two dongles, built from the same `totem_dongle` shield:

- `totem_dongle`: a XIAO BLE with a 128x64 OLED (`totem_dongle_oled` + `dongle_display` shields).
- `totem_dongle_halcyon`: splitkb's [Halcyon dongle](https://docs.splitkb.com/product-guides/halcyon-dongle), no display. `halcyon_reset` is its settings reset.

The halves pair with one dongle at a time; to switch, reset the halves (`seed_reset`) and the new dongle, then pair again.

## Laptop keyboard (kanata)

The `kanata/` folder ports the home row mods, combos and symbol layers to a laptop keyboard.
See [kanata/README.md](kanata/README.md).

## To-do's

- improvement to shortcut layer, and rethinking how to access it

## Changelog

### 2026-12-16

- adding a Halcyon dongle build next to the XIAO dongle with display

### 2026-12-12

- adding a kanata config for the laptop keyboard (home row mods, combos, symbol layers)

### 2024-06-08
                        
- using urobs work as basis
- adding DASBOB and generalization
- rewoking some layers
- reworking thumb keys (might need to move some layer activation too)

### 2024-01-18

- home row mods instead of auto-shift
- simpler combos for shortcuts, and one for idea shortcuts directly

#### home row mods

As it turns out HRMs with auto-shift are a little bit complicated. 
I opted into two layers, one with auto-shift, and one with HMRs.
Let's see which one I prefer.

## my keyboards

### Totem

[Here](https://github.com/GEIGEIGEIST/totem) you can find the hardware files and build guide.

TOTEM is a 38-key column-staggered split keyboard.
My version is the Bluetooth version, assembled and provided by http://keep.supply.

Additionally, I am using a third SEEED XIAO BLE as a dongle.

### DASBOB

![DASBOB layout](/keymap-drawer/dasbob.svg)
