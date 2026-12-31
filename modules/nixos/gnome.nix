{ config, ... }:
let
  inherit (config) username;
in
{
  flake.nixosModules.gnome =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.nixosModules.gnome;
    in
    {
      options = {
        nixosModules.gnome = {
          enable = lib.mkEnableOption "nixosModules.gnome";
        };
      };

      config = lib.mkIf cfg.enable {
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
    };
}
