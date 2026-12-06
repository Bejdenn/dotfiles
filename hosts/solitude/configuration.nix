{
  self,
  inputs,
  ...
}:
{
  flake.nixosConfigurations.solitude = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.desktop
      {
        imports = [ ./_hardware-configuration.nix ];
        networking.hostName = "solitude";
        home-manager.users.dennisbejze = self.homeModules.desktop;
      }
    ];
  };
}
