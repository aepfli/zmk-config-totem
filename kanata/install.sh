#!/usr/bin/env bash
# Install kanata (Arch/AUR) and link this config for the current user.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"

yay -S --needed kanata-bin
sudo groupadd -f uinput
sudo usermod -aG input,uinput "$USER"
echo 'KERNEL=="uinput", MODE="0660", GROUP="uinput", OPTIONS+="static_node=uinput"' \
  | sudo tee /etc/udev/rules.d/99-kanata-uinput.rules >/dev/null
echo uinput | sudo tee /etc/modules-load.d/uinput.conf >/dev/null
sudo modprobe uinput
sudo udevadm control --reload-rules
sudo udevadm trigger

mkdir -p ~/.config/kanata ~/.config/systemd/user
ln -sfn "$here/kanata.kbd" ~/.config/kanata/kanata.kbd
mkdir -p ~/.local/bin
ln -sfn "$here/kanata-toggle" ~/.local/bin/kanata-toggle
cp "$here/kanata.service" ~/.config/systemd/user/kanata.service  # systemd ignores units symlinked from outside

kanata --cfg ~/.config/kanata/kanata.kbd --check
systemctl --user daemon-reload
systemctl --user enable kanata.service
echo "Done. Log out and back in so the new groups apply; kanata then starts on login."
