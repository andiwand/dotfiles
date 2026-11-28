# AGENTS.md

Personal dotfiles managed with chezmoi. The repo is **public**.

- Source files live in `home/` (`.chezmoiroot`). Use chezmoi naming (`dot_`, `private_`,
  `.tmpl`, `run_onchange_`). Template data is in `home/.chezmoidata.yaml`.
- Never add secrets, tokens, private keys, internal host names or IP addresses. Those belong in
  the private `infra` repo (SSH hosts go to `~/.ssh/config.d/` from there).
- Files must work on macOS and Linux. Guard OS-specific parts with
  `{{ if eq .chezmoi.os "darwin" }}`, and use `.chezmoiignore` for whole files.
- Nothing may prompt during `chezmoi init`: `infra` applies this repo on remote hosts without a TTY.
- Check a change without touching your home directory:
  `chezmoi --source . --destination "$(mktemp -d)" apply --exclude scripts` and inspect the result,
  or `chezmoi --source . diff` to compare against your real home.
