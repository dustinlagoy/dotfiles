# mise tool groups

Every command-line tool these dotfiles and the helix-image containers use is
pinned here, once, in one of the group files under `groups/`:

| File          | Tools                                                    | Needs     |
| ------------- | -------------------------------------------------------- | --------- |
| `shell.toml`  | starship, zellij, fzf, delta                             |           |
| `text.toml`   | Markdown/Typst/prose/Dockerfile language servers, prettier | `node.toml` |
| `python.toml` | ruff, ty, pylsp, poetry                                  | `uv.toml` |
| `go.toml`     | gopls, golines                                           | Go itself |
| `agents.toml` | crush, markitdown-mcp, trafilatura                       | `uv.toml` |
| `helix.toml`  | Helix and its runtime, from helix-image's CI packages    |           |
| `node.toml`   | Node.js                                                  |           |
| `uv.toml`     | uv                                                       |           |

mise reads every `*.toml` in `~/.config/mise/conf.d/` and `/etc/mise/conf.d/`,
and a plain `mise install` installs exactly the tools in the files present. So
which tools a machine gets is decided by which group files it has.

`bootstrap.sh GROUP...` installs a pinned mise and enables those groups. Each
dotfiles directory that needs tools calls it and then runs `mise install`:
`zsh/install.sh` enables `shell`, `agent/install.sh` enables `agents uv`.

- **Workstation (normal user):** the group files are symlinked into
  `~/.config/mise/conf.d`, so `mise upgrade --bump` edits the files in this
  repo.
- **helix-image containers (root):** each feature enables only its own groups,
  which are copied to `/etc/mise/conf.d/` so every user can read them.

The directory is deliberately not called `conf.d/`: mise treats a repo's
`mise/conf.d/*.toml` as project config, so it would load every group (and
complain they're untrusted) whenever it runs inside this repo.

Don't pin a tool in more than one file. When the same tool is in two files,
mise uses one of them and `mise upgrade --bump` only rewrites that one, so the
other copy silently goes stale. Shared runtimes live in their own files for
this reason.

Updating:

    mise outdated          # list tools with newer releases
    mise upgrade --bump    # upgrade them and rewrite the pins in these files
