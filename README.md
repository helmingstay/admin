# admin, branch `carya-incus`

Dotfiles for inside the container (Incus container `paseo` on host `carya`): a minimal set, kept apart from the
host branches because the container has none of carya's host tools (mamba, mise, nvm, cargo,
tmux, vim plugins). Started from scratch (orphan branch), 2026-12-01.

| File | From carya, minus |
|---|---|
| `dotfiles/.zshrc` | ssh-agent startup, mamba/mise/nvm/cargo setup, Postgres variables, host-only aliases; adds a dark green `[in]` prompt tag and a steady cursor |
| `dotfiles/.inputrc` | (unchanged) |
| `dotfiles/.vimrc` | plugins (pathogen, slime, airline, solarized), GUI and build mappings, and minor cleanup |
| `dotfiles/.config/zellij/config.kdl` | (new) zsh as zellij's shell |

`link.sh` links them into `$HOME`. The container's environment (PATH, `CLAUDE_CONFIG_DIR`)
comes from `~/.zshenv`, written by the container setup, not from this branch.
