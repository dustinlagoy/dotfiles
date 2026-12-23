#!/bin/bash
mkdir -p "$HOME/.config/sway"
../../link.sh "$(pwd)/config" "$HOME/.config/sway/config"

# optional machine specific overrides
host_config="$(pwd)/hosts/$(uname -n)"
if [ -f "$host_config" ]
then
  ../../link.sh "$host_config" "$HOME/.config/sway/host.conf"
fi
