# dotfiles

Personal dotfiles managed with [chezmoi](https://chezmoi.io), using an
XDG-first layout (most config lives under `~/.config`).

The repo lives under `~/repos/` (so `pullall` keeps it fresh) and is wired to
chezmoi's default source location via a symlink:

```
~/.local/share/chezmoi  ->  ~/repos/dotfiles
```

## Layout

chezmoi source-state naming: a `dot_` prefix becomes a leading `.`, and a
`.tmpl` suffix means the file is a Go template (rendered per-machine).

| Source | Target | Notes |
|---|---|---|
| `dot_zshenv` | `~/.zshenv` | sets `ZDOTDIR` → `~/.config/zsh` |
| `dot_config/zsh/dot_zshrc.tmpl` | `~/.config/zsh/.zshrc` | main zsh config |
| `dot_bashrc`, `dot_bash_profile` | `~/.bashrc`, `~/.bash_profile` | thin loaders |
| `dot_config/bash/bashrc.tmpl` | `~/.config/bash/bashrc` | main bash config |
| `dot_config/shell/aliases.tmpl` | `~/.config/shell/aliases` | shared by zsh + bash |
| `dot_config/git/config.tmpl` | `~/.config/git/config` | identity + signing (per-OS) |
| `dot_config/starship.toml` | `~/.config/starship.toml` | gruvbox_dark prompt |
| `dot_config/tmux/` | `~/.config/tmux/` | `tmux.conf` + `tmux.remote.conf` |
| `dot_config/ghostty/` | `~/.config/ghostty/` | `config` + modular `*.ghostty` |
| `dot_config/nvim/` | `~/.config/nvim/` | LazyVim |
| `dot_config/homebrew/Brewfile.tmpl` | `~/.config/homebrew/Brewfile` | package manifest |
| `dot_vimrc`, `dot_vim/` | `~/.vimrc`, `~/.vim/` | classic vim (kept in `$HOME`) |
| `private_dot_claude/` | `~/.claude/` | Claude Code `settings.json` + skills |
| `run_onchange_after_install-packages.sh.tmpl` | (script) | installs Homebrew + `brew bundle` |
| `.chezmoi.toml.tmpl` | (config) | prompts for name/email/signing key on init |

Shells: `zsh` reads `~/.zshenv` (from `$HOME`, unavoidable) which points
`ZDOTDIR` at `~/.config/zsh`. `bash` can't do XDG for its rc files, so
`~/.bashrc` is a one-line loader for `~/.config/bash/bashrc`.

## Daily use

```sh
chezmoi edit ~/.config/zsh/.zshrc   # edit a managed file (alias: vidot)
chezmoi diff                        # preview what would change in $HOME
chezmoi apply                       # apply changes to $HOME
chezmoi cd                          # jump into the source repo (alias: cddot)
chezmoi re-add <path>               # pull edits made directly in $HOME back into the repo
```

## Bootstrap on a new machine

```sh
# 1. install chezmoi
brew install chezmoi         # or: sh -c "$(curl -fsLS get.chezmoi.io)"

# 2. clone this repo into ~/repos
git clone git@github.com:hermdog/dotfiles.git ~/repos/dotfiles

# 3. point chezmoi's source at it and initialize (prompts for name/email/signing key)
ln -s ~/repos/dotfiles ~/.local/share/chezmoi
chezmoi init                 # add --promptDefaults to accept the baked-in defaults

# 4. review, then apply (also runs brew bundle to install packages)
chezmoi diff
chezmoi apply
```

## Machine-specific / untracked overrides

- `~/.config/zsh/local.zsh` and `~/.config/bash/local.bash` are sourced last
  (not tracked) — use them for host-specific bits like puppet paths.
- `~/.config/ghostty/local.ghostty` is an optional, untracked ghostty override.
- Per-machine values (name, email, signing key) live in
  `~/.config/chezmoi/chezmoi.toml`, generated from `.chezmoi.toml.tmpl` on `chezmoi init`.

## Packages

`~/.config/homebrew/Brewfile` is the package manifest, applied automatically by
`run_onchange_after_install-packages.sh` on `chezmoi apply` (or manually via
`brew bundle --file="$HOME/.config/homebrew/Brewfile"`). It includes the neovim
/ LazyVim toolchain (ripgrep, fd, fzf, lazygit, node, prettier, luarocks).

## TODO

- Linux credential management (git uses `credential.helper = cache` on Linux;
  macOS uses `osxkeychain`). Consider libsecret / `pass` / 1Password CLI.
- Optional: install a Nerd Font system-wide (`font-jetbrains-mono-nerd-font`)
  for glyphs outside Ghostty (Ghostty bundles one).
