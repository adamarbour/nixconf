# User configuration

`hyphasis` opts into Hjem for `adam` via [`adam.nix`](adam.nix). Hjem installs Git and the GitHub CLI (`gh`) for Adam. NixOS still owns account creation, login groups, and privileges.

## Git

Hjem manages `~/.config/git/config` with Adam's GitHub no-reply identity, `main` for new repositories, pruning of stale remote-tracking branches on fetch, fast-forward-only pulls, and simple pushes. It does not overwrite an existing unmanaged file at that path. Back up and move any such file before activation, and migrate any settings you want to keep. Settings in `~/.gitconfig` and repo-local `.git/config` take precedence over the Hjem baseline.

After activation, verify the effective identity from your repository:

```sh
git config --show-origin --get user.name
git config --show-origin --get user.email
git var GIT_AUTHOR_IDENT
```

## GitHub

After activation, run `gh auth login --hostname github.com` as Adam and choose the protocol for your Git remotes. For HTTPS, run `gh auth setup-git` to use the CLI as Git's credential helper. For SSH, see [YubiKey SSH setup](../hosts/hyphasis/yubikey.md#outbound-ssh). Check the CLI login with `gh auth status --hostname github.com`. Authentication is interactive; never put tokens or private keys in Nix or Git.
