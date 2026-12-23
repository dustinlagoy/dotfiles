#!/bin/bash
mkdir -p "$HOME/.config/sway"
../../link.sh "$(pwd)/config" "$HOME/.config/sway/config"

# optional machine specific overrides
host_config="$(pwd)/hosts/$(uname -n)"
if [ -f "$host_config" ]
then
  ../../link.sh "$host_config" "$HOME/.config/sway/host.conf"
fi

# custom status bar modules
mkdir -p "$HOME/.config/py3status/modules"
../../link.sh "$(pwd)/mydisks.py" "$HOME/.config/py3status/modules/mydisks.py"

# status bar config, shared with i3
mkdir -p "$HOME/.config/i3status"
../../link.sh "$(realpath ../i3/i3status_config)" "$HOME/.config/i3status/config"
