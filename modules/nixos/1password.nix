_: {
  flake.nixosModules._1password = {
    programs = {
      _1password.enable = true;
      _1password-gui = {
        enable = true;
        polkitPolicyOwners = [ "dennisbejze" ];
      };
    };
  };
}
