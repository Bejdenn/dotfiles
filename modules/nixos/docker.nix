{ self, config, ... }:
let
  inherit (config) username;
in
{
  flake.modules.nixos.docker =
    {
      pkgs,
      lib,
      ...
    }:
    {
      home-manager.users.${username}.imports = [ self.modules.homeManager.docker ];

      virtualisation.docker = {
        enable = false;

        rootless = {
          enable = true;
          setSocketVariable = true;
        };
      };

      boot.kernel.sysctl = {
        "net.ipv4.ip_forward" = 1;
      };

      environment.systemPackages = with pkgs; [
        lazydocker
      ];
    };
}
