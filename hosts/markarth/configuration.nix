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
    modules = with self.modules.nixos; [
      desktop
      gnome

      {
        imports = [ ./_hardware-configuration.nix ];
        networking.hostName = hostName;
      }
    ];
  };
}
