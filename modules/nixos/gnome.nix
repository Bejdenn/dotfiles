{ self, config, ... }:
let
  inherit (config) username;
in
{
  flake.modules.nixos.gnome =
    { pkgs, ... }:
    {
      home-manager.users.${username}.imports = [ self.modules.homeManager.gnome ];

      services = {
        displayManager = {
          autoLogin.user = username;
          gdm.enable = true;
        };
        desktopManager.gnome.enable = true;
      };

      qt = {
        enable = true;
        platformTheme = "gnome";
        style = "adwaita-dark";
      };

      environment.systemPackages = with pkgs.gnomeExtensions; [
        alphabetical-app-grid
        appindicator
        blur-my-shell
        night-theme-switcher
        tophat
      ];
    };
}
