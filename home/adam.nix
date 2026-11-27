{ lib, pkgs, ... }:

{
  enable = true;

  packages = with pkgs; [
    git
    gh
  ];

  xdg.config.files."git/config" = {
    clobber = false;
    generator = lib.generators.toGitINI;
    value = {
      user = {
        name = "Adam Arbour";
        email = "845679+adamarbour@users.noreply.github.com";
      };
      init.defaultBranch = "main";
      fetch.prune = true;
      pull.ff = "only";
      push.default = "simple";
    };
  };
}
