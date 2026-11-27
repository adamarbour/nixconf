# Secrets

`sops-nix` is the planned secrets integration. When a host needs it, pin and import the module explicitly, configure SOPS recipients, and declare only that host's secrets in NixOS. Give each consumer access to its runtime secret file rather than passing plaintext through a Nix expression.

Only commit encrypted SOPS documents and public recipient policy. Provision private decryption keys outside Git and the Nix store. No secrets are configured yet.
