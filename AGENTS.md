# mise-config — agent instructions

- This repository is the canonical provisioning for the Windows host
  (`terminal.backend: local` for Hermes). `nix-config` remains the canonical
  setup for macOS and WSL2; do not change its policy ("Mise is project-level
  only") from here.
- `mise.toml` is the single source: tools under `[tools]`, machine packages
  under `[bootstrap.packages]`, file deployment under `[dotfiles]`, scripts
  under `tasks/`.
- On Windows there is no symlink privilege: deploy files by copy or track, and
  make drift visible with `mise dot status`. Do not assume read-only links.
- Hermes commands are non-interactive: anything that must be callable from
  them needs a shim on the user PATH, not just shell activation.
- Never commit secrets, tokens, `.env`, or machine-local state.
- Pin versions with `mise lock`; run `mise install --locked` in verification.
- `ghtkn` runs in keyring mode on this host (no agent); `ghtkn auth` is the
  only interactive step and must be run by the user.