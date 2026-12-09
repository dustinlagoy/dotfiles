#!/bin/bash
../link.sh "$(pwd)/zshrc" "$HOME/.zshrc"
../link.sh "$(pwd)/starship.toml" "$HOME/.config/starship.toml"
mkdir -p "$HOME/.config/zellij"
../link.sh "$(pwd)/zellij.kdl" "$HOME/.config/zellij/config.kdl"
../mise/bootstrap.sh shell
mise install
