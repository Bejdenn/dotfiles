{ config, ... }:
let
  inherit (config) username;
in
{
  flake.modules.nixos._1password = {
    programs = {
      _1password.enable = true;
      _1password-gui = {
        enable = true;
        polkitPolicyOwners = [ username ];
      };
    };
  };
}
