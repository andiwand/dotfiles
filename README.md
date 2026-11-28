# dotfiles

My shell, git, editor and package setup for macOS and Linux, managed with
[chezmoi](https://chezmoi.io).

The machines themselves (packages, users, services, private SSH hosts) are set up by my private
`infra` repo, which also applies these dotfiles on every host it manages.

## New machine

```sh
sh -c "$(curl -fsLS https://raw.githubusercontent.com/andiwand/dotfiles/main/install.sh)"
```

This installs chezmoi into `~/.local/bin`, clones this repo to `~/.local/share/chezmoi` and
applies it. On macOS it then runs `brew bundle` with `~/.Brewfile`, so install
[Homebrew](https://brew.sh) first.

## Day to day

| What                                  | Command                                      |
| ------------------------------------- | -------------------------------------------- |
| Edit a file, then apply it            | `chezmoi edit --apply ~/.zshrc`              |
| See what `apply` would change         | `chezmoi diff`                               |
| Take a file you changed by hand back  | `chezmoi re-add ~/.zshrc`                    |
| Start tracking a new file             | `chezmoi add ~/.config/foo/config`           |
| Pull and apply changes from GitHub    | `chezmoi update`                             |
| Commit and push                       | `chezmoi cd`, then git as usual              |

## Layout

Everything chezmoi installs lives in [`home/`](home) (see `.chezmoiroot`). File names follow
chezmoi's conventions: `dot_zshrc` becomes `~/.zshrc`, `private_` sets mode 0600/0700, and
`.tmpl` files are templates.

| Source                                     | Target                          | Notes |
| ------------------------------------------ | ------------------------------- | ----- |
| `dot_zprofile.tmpl`, `dot_zshrc.tmpl`      | `~/.zprofile`, `~/.zshrc`       | macOS-only parts behind `.chezmoi.os` |
| `dot_config/git/config.tmpl`, `ignore`     | `~/.config/git/`                | commits are signed if `~/.ssh/id_rsa.pub` exists |
| `dot_vimrc`, `dot_config/nvim/init.vim`    | `~/.vimrc`, `~/.config/nvim/`   | Neovim sources the Vim config |
| `private_dot_ssh/private_config`           | `~/.ssh/config`                 | generic only; hosts come from `~/.ssh/config.d/` |
| `dot_config/ghostty/`                      | `~/.config/ghostty/`            | terminal; Tokyo Night themes in `themes/` |
| `dot_config/tmux/tmux.conf`                | `~/.config/tmux/tmux.conf`      | truecolor, OSC 52 clipboard, ANSI-colored bar |
| `.chezmoiexternal.toml`                    | `~/.local/share/nvim/site/pack/` | clones tokyonight.nvim |
| `dot_Brewfile`                             | `~/.Brewfile`                   | macOS only |
| `run_onchange_after_brew-bundle.sh.tmpl`   | (script)                        | runs `brew bundle` when the Brewfile changes |

## tmux

On hosts you SSH into, the shell attaches to a tmux session called `main` (created on first use),
so work survives a dropped connection. Detach with `C-b d`, which also ends the SSH session.
Locally there is no tmux by default: Ghostty's own scrollback, selection, tabs and splits work
natively, which they cannot inside tmux.

Inside tmux, the mouse wheel scrolls tmux's history, and dragging selects (scrolling along) and
copies to the local clipboard, also through SSH. Shift+drag gives Ghostty's native selection of
the visible screen.

## Colors

Everything uses [Tokyo Night](https://github.com/folke/tokyonight.nvim): Night when macOS is
dark, Day when it is light.

- The colors come from the terminal on the machine you sit at, never from the remote host. Ghostty
  holds the palette (`dot_config/ghostty/themes/`) and switches with the system appearance.
- The prompt, `ls`, `grep`, git and the tmux bar only use the 16 ANSI colors, so they show in
  Tokyo Night locally, in tmux, and over any number of SSH hops, and follow light/dark too. Vim
  with its default scheme does the same.
- Neovim 0.10+ uses the full truecolor theme and asks the terminal whether it is dark or light.
- Over SSH, Ghostty installs its terminfo on the host or falls back to `xterm-256color`. On hosts
  that `infra` manages, `ncurses-term` provides `tmux-256color` and sshd accepts `COLORTERM`.

## What stays out of this repo

This repo is public. These never go in:

- Secrets: tokens (`~/.npmrc`, `~/.config/gh/hosts.yml`), private keys, passwords.
- Private hosts: SSH entries for home and work machines go in `~/.ssh/config.d/`, from `infra`.
- Per-machine state: `~/.gitconfig` (git writes `maintenance.repo` and similar there; the
  shared config is `~/.config/git/config`) and `~/.zshrc.local`.
- Files apps rewrite on their own (htop, flameshot), which would show up as constant drift.
