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
      {
        services.openssh = {
          enable = true;
          ports = [ 22 ];
        };
      }
    ];
  };
}
