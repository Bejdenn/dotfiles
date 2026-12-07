_: {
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
    with lib;
    {
      options = {
        nixosModules.gnome = {
          enable = mkEnableOption "nixosModules.gnome";
        };
      };

      config = mkIf cfg.enable {
        services = {
          displayManager = {
            autoLogin.user = "dennisbejze";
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
