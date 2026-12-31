{
  self,
  inputs,
  config,
  ...
}:
let
  inherit (config) username;
in
{
  flake.nixosConfigurations.riften = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.modules.nixos.base
      self.modules.nixos.tailscale
      {
        imports = [ ./_hardware-configuration.nix ];
        networking.hostName = "riften";
        home-manager.users.${username} = self.modules.homeManager.base;
      }
      (
        {
          pkgs,
          lib,
          config,
          ...
        }:
        {
          services = {
            forgejo = {
              enable = true;
              package = pkgs.forgejo;
              settings = {
                server =
                  let
                    domain = "git.rohu-themis.ts.net";
                  in
                  {
                    DOMAIN = domain;
                    SSH_DOMAIN = domain;
                    ROOT_URL = "https://${domain}";
                    SSH_PORT = lib.lists.head config.services.openssh.ports;
                  };
              };
            };

            openssh = {
              enable = true;
              ports = [ 22 ];
            };
          };
        }
      )
    ];
  };
}
