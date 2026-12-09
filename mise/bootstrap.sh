#!/usr/bin/env bash
# Install a pinned mise binary and choose which tool groups it will manage.
# Does not install any tools; run `mise install` afterwards.
#
#   bootstrap.sh GROUP...    enable those groups, e.g. `text node`
#
# Groups are the files in groups/
set -o errexit -o nounset -o pipefail

export MISE_VERSION=2026.12.5

here="$(cd "$(dirname "$0")" && pwd)"

installed_version="$(mise --version 2>/dev/null | cut -d' ' -f1 || true)"
if [ "$installed_version" != "$MISE_VERSION" ]
then
  curl -fsSL https://mise.run | sh
fi

for group in "$@"
do
  if [ "$(id -u)" -eq 0 ]
  then
    install -D -m 644 "$here/groups/$group.toml" "${MISE_SYSTEM_DIR:-/etc/mise}/conf.d/$group.toml"
  else
    mkdir -p "$HOME/.config/mise/conf.d"
    "$here/../link.sh" "$here/groups/$group.toml" "$HOME/.config/mise/conf.d/$group.toml"
  fi
done
