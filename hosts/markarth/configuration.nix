{
  self,
  inputs,
  ...
}:
{
  flake.nixosConfigurations.markarth = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      desktop
      gnome

      {
        imports = [ ./_hardware-configuration.nix ];
        networking.hostName = "markarth";
        home-manager.users.dennisbejze = self.homeModules.desktop;

        nixosModules.gnome.enable = true;
      }
    ];
  };
}
