{
  self,
  inputs,
  ...
}:
{
  flake.nixosConfigurations.markarth = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.desktop
      {
        imports = [ ./_hardware-configuration.nix ];
        networking.hostName = "markarth";
        home-manager.users.dennisbejze = self.homeModules.desktop;
      }
    ];
  };
}
