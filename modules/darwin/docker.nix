{ self, config, ... }:
let
  inherit (config) username;
in
{
  flake.modules.darwin.docker = { pkgs, ... }: {
    home-manager.users.${username}.imports = [ self.modules.homeManager.docker ];

    homebrew.casks = [ "docker-desktop" ];

    environment.systemPackages = [ pkgs.lazydocker ];
  };
}
