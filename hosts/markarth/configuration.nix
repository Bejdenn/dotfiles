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
    modules = with self.modules.nixos; [
      desktop
      gnome

      {
        imports = [ ./_hardware-configuration.nix ];
        networking.hostName = "markarth";
        home-manager.users.${username}.imports = with self.modules.homeManager; [
          desktop
          gnome
        ];
      }
    ];
  };
}
