{
  security = {
    sudo = {
      enable = true;
      wheelNeedsPassword = true;
    };

    pam = {
      # Use the token as an alternative to the account password, only for sudo.
      services.sudo.u2f = {
        enable = true;
        control = "sufficient";
      };
      u2f.settings = {
        authfile = "/etc/u2f_keys";
        cue = true;
        pinverification = 1;
        userpresence = 1;
      };
    };
  };
}
