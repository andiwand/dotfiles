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
| `dot_Brewfile`                             | `~/.Brewfile`                   | macOS only |
| `run_onchange_after_brew-bundle.sh.tmpl`   | (script)                        | runs `brew bundle` when the Brewfile changes |

## What stays out of this repo

This repo is public. These never go in:

- Secrets: tokens (`~/.npmrc`, `~/.config/gh/hosts.yml`), private keys, passwords.
- Private hosts: SSH entries for home and work machines go in `~/.ssh/config.d/`, from `infra`.
- Per-machine state: `~/.gitconfig` (git writes `maintenance.repo` and similar there; the
  shared config is `~/.config/git/config`) and `~/.zshrc.local`.
- Files apps rewrite on their own (htop, flameshot), which would show up as constant drift.
