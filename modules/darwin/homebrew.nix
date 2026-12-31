{ config, ... }:
let
  inherit (config) username;
in
{
  flake.modules.darwin.homebrew = {
    home-manager.users.${username}.programs.zsh.oh-my-zsh.plugins = [ "brew" ];

    homebrew = {
      enable = true;
      onActivation.cleanup = "zap";
    };
  };
}
