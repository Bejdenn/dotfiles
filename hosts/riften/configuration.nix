{
  self,
  inputs,
  ...
}:
let
  hostName = baseNameOf ./.;
in
{
  flake.nixosConfigurations.${hostName} = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.modules.nixos.base
      self.modules.nixos.tailscale
      {
        imports = [ ./_hardware-configuration.nix ];
        networking.hostName = hostName;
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
