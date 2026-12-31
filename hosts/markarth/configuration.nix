{
  self,
  inputs,
  ...
}:
{
  flake.nixosConfigurations.markarth = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.modules.nixos; [
      desktop
      gnome

      {
        imports = [ ./_hardware-configuration.nix ];
        networking.hostName = "markarth";
      }
    ];
  };
}
