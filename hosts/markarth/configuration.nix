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
  flake.nixosConfigurations.markarth = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      desktop
      gnome

      {
        imports = [ ./_hardware-configuration.nix ];
        networking.hostName = "markarth";
        home-manager.users.${username} = self.homeModules.desktop;

        nixosModules.gnome.enable = true;
      }
    ];
  };
}
