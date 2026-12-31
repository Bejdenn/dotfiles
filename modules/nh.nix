{ config, ... }:
let
  inherit (config) username;
in
{
  flake.modules.generic.nh =
    { config, ... }:
    {
      programs.nh = {
        enable = true;
        flake = "${config.users.users.${username}.home}/Projects/dotfiles";
      };
    };
}
