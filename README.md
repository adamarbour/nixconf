# NixOS configuration

`hyphasis` is both the flake target and the configured network hostname for the current desktop (formerly the `workstation` target). See the [hardware inventory](hosts/hyphasis/README.md) for diagnostics and unverified features.

- `hosts/<name>/default.nix` owns machine-specific policy, accounts, and the installed `system.stateVersion`. Each host imports its own generated `hardware-configuration.nix`; keep that file separate from hand-written settings.
- `profiles/desktop.nix` composes the current Plasma desktop. `profiles/gaming.nix` adds launchers, runtimes, and tools for [local gaming](hosts/hyphasis/gaming.md), and `profiles/server.nix` imports only shared Nix defaults. Hosts choose their profiles explicitly.
- `modules/nixos/` contains reusable system modules. Import them explicitly so it's clear which hosts use them.
- [`home/`](home/) documents Hjem's Git and GitHub setup for Adam on `hyphasis`. [`secrets/`](secrets/) documents where to wire in `sops-nix`, which is not enabled yet.
- `dev/shell.nix` contains the Pi coding agent and development tools. Run `nix develop` and then `pi`. Follow `AGENTS.md` when using an agent.

To add a host, create `hosts/<name>/` with that machine's hardware file and host module, choose a profile, and add a named `nixosConfigurations` entry in `flake.nix`. The hardware module defines `nixpkgs.hostPlatform` for `hyphasis`; define it explicitly in the host module if the new host's hardware file does not supply it. Use stable `nixpkgs` by default; unstable currently supplies only dev-shell tools. Update pinned inputs in a separate, reviewed change.

## Validate without activating

Git-backed flakes ignore untracked files. Make new files visible with `git add -N <paths>` before evaluating or building. Review both `git diff` and `git diff --cached` before committing.

```sh
find . -name '*.nix' ! -name hardware-configuration.nix -print0 | xargs -0 nixfmt --check
statix check --ignore '**/hardware-configuration.nix' .
find . -name '*.nix' ! -name hardware-configuration.nix -print0 | xargs -0 deadnix --fail
nix eval --no-write-lock-file --raw .#nixosConfigurations.hyphasis.config.system.build.toplevel.drvPath
nix build --no-link --no-write-lock-file .#nixosConfigurations.hyphasis.config.system.build.toplevel
git diff --check
```

Generated hardware files are exempt from formatting and linting so they can be kept byte-for-byte. After reviewing a successful build, the operator can activate on the intended machine with `sudo nixos-rebuild switch --flake .#hyphasis`. This is not part of validation.
