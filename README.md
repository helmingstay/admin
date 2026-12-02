# admin, branch `carya-incus`

Dotfiles for inside the container (Incus container `dev` on host `carya`): a minimal set, kept apart from the
host branches because the container has none of carya's host tools (mamba, mise, nvm, cargo,
tmux, vim plugins). Started from scratch (orphan branch), 2026-12-01.

| File | From carya, minus |
|---|---|
| `dotfiles/.zshrc` | ssh-agent startup, mamba/mise/nvm/cargo setup, Postgres variables, host-only aliases; adds a dark green `[in]` prompt tag, a steady cursor and prompt marks (OSC 133) |
| `dotfiles/.inputrc` | (unchanged) |
| `dotfiles/.vimrc` | plugins (pathogen, slime, airline, solarized), GUI and build mappings, and minor cleanup |
| `dotfiles/.config/zellij/config.kdl` | (new) zellij set up like carya's tmux (keys below) |
| `dotfiles/.config/zellij/layouts/tmux.kdl` | (new) bottom status bar (zjstatus), coloured like carya's tmux |
| `bin/display.mem.sh` | (unchanged; tmux's FreeMem widget) |
| `bin/display.load.sh` | (new) 1-minute load average |

## zellij keys

Sessions start **locked**: every key goes to the program. `Ctrl a` is the prefix (tmux mode);
after it, zellij shows that mode's keys in a corner. Every action returns to locked.

| Keys | Action |
|---|---|
| `Ctrl a` then `-` / `"`, `\|` / `%` | split down / right |
| `Ctrl a` then `h j k l` (or arrows), `o` | move between panes, next pane |
| `Ctrl a` then `z`, `x`, `Space` | fullscreen pane, close pane, next layout |
| `Ctrl a` then `c`, `n`, `p`, `,` | new tab, next, previous, rename |
| `Ctrl j` / `Ctrl k` | next / previous tab (no prefix, as carya's `bind -n`) |
| `Ctrl a` then `a` or `[` | scroll mode: `j k`, `PageUp/PageDown`, `u d`, `[ ]` prompts, `/` search, `e` scrollback in vim, `c` copy last command's output, `Esc` back |
| `Ctrl PageUp` / `Ctrl PageDown` | scroll a page (no prefix; bare PageUp/PageDown stay with the program) |
| `Ctrl Up` / `Ctrl Down` | previous / next shell prompt (needs the prompt marks in `.zshrc`) |
| `Ctrl a` then `s`, `d` | sessions (list, switch, create), detach |
| `Ctrl a` then `?` | hide / show the status bar |
| `Ctrl a` then `Ctrl a` | send a literal `Ctrl a` |

Mouse selections are copied to the X primary selection: paste them with a middle-click.

The status bar needs zjstatus at `~/.local/share/zellij/plugins/zjstatus.wasm`, installed by
the container setup; zellij asks once to grant its permissions.

`link.sh` links them into `$HOME`. The container's environment (PATH, `CLAUDE_CONFIG_DIR`)
comes from `~/.zshenv`, written by the container setup, not from this branch.
