# Dustin's dotfiles

Keeping track of dotfiles. Just clone and run `./install.sh`

Command-line tools (language servers, formatters, starship, zellij, fzf,
delta, ...) are installed with [mise](https://mise.jdx.dev). Their versions are
pinned in groups under `mise/groups/`, which the helix-image containers also
install from; see `mise/README.md`. Run `mise outdated` to see what has newer
releases and `mise upgrade --bump` to update the pins.
