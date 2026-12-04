_: {
  flake = let
    extensions = pkgs:
      with pkgs.gnomeExtensions; [
        alphabetical-app-grid
        appindicator
        blur-my-shell
        night-theme-switcher
        tophat
      ];
  in {
    homeModules.gnome = {
      config,
      pkgs,
      lib,
      ...
    }: let
      cfg = config.homeModules.gnome;
    in
      with lib; {
        options = {
          homeModules.gnome = {
            enable = mkOption {
              default = pkgs.stdenv.hostPlatform.isLinux; # FIXME: Should be dependent on enable state of GNOME itself
              type = with types; bool;
              description = ''
                Enable home-manager module to apply various customizations to GNOME.
              '';
            };
          };
        };
        config = mkIf cfg.enable {
          dconf = {
            enable = true;
            settings = {
              "org/gnome/desktop/interface" = {
                show-battery-percentage = true;
                accent-color = "blue";
              };

              "org/gnome/desktop/calendar".show-weekdate = true;

              "org/gnome/desktop/datetime".automatic-timezone = true;

              "org/gnome/system/location".enabled = true;

              "org/gnome/shell" = {
                favorite-apps = [
                  "1password.desktop"
                  "com.mitchellh.ghostty.desktop"
                  "nvim.desktop"
                  "spotify.desktop"
                  "obsidian.desktop"
                  "org.gnome.Nautilus.desktop"
                  "org.gnome.Settings.desktop"
                  "fastmail.desktop"
                  "firefox.desktop"
                ];

                "always-show-log-out" = true;
                enabled-extensions = map (pkg: pkg.extensionUuid) (extensions pkgs);
              };

              "org/gnome/nautilus/preferences" = {
                default-folder-viewer = "list-view";
              };

              "org/gnome/nautilus/list-view".default-zoom-level = "small";

              "org/gnome/shell/extensions/tophat" = {
                show-icons = true;
                show-cpu = true;
                show-mem = true;
                show-disk = false;
                network-usage-unit = "bits";
              };

              "org/gnome/shell/extensions/alphabetical-app-grid" = {
                folder-order-position = "end";
              };

              "org/gnome/desktop/wm/keybindings" = {
                toggle-fullscreen = ["F11"];
                switch-to-workspace-1 = ["<Super>1"];
                switch-to-workspace-2 = ["<Super>2"];
                switch-to-workspace-3 = ["<Super>3"];
                switch-to-workspace-4 = ["<Super>4"];
                move-to-workspace-1 = ["<Shift><Super>1"];
                move-to-workspace-2 = ["<Shift><Super>2"];
                move-to-workspace-3 = ["<Shift><Super>3"];
                move-to-workspace-4 = ["<Shift><Super>4"];
                switch-input-source = [];
              };

              "org/gnome/shell/keybindings" = {
                switch-to-application-1 = ["<Alt>1"];
                switch-to-application-2 = ["<Alt>2"];
                switch-to-application-3 = ["<Alt>3"];
                switch-to-application-4 = ["<Alt>4"];
                switch-to-application-5 = ["<Alt>5"];
                switch-to-application-6 = ["<Alt>6"];
              };

              "org/gnome/mutter" = {
                dynamic-workspaces = false;
              };

              "org/gnome/desktop/wm/preferences" = {
                num-workspaces = 5;
              };

              "org/gnome/desktop/wm/keybindings" = {
                close = ["<Super>w"];
              };

              "org/gnome/settings-daemon/plugins/media-keys" = {
                custom-keybindings = [
                  "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/"
                  "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1/"
                  "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom2/"
                  "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom3/"
                  "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom4/"
                  "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom5/"
                  "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom6/"
                ];
              };

              "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0" = {
                name = "1Password Quick Access";
                command = "1password --quick-access";
                binding = "<Shift><Control>space";
              };

              "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1" = {
                name = "Open Terminal";
                command = "ghostty";
                binding = "<Super>Return";
              };

              "org/gnome/settings-daemon/plugins/color" = {
                night-light-enabled = true;
                night-light-enabled-automatic = true;
                night-light-temperature = "uint32 4200";
              };

              "org/gnome/shell/extensions/nightthemeswitcher/color-scheme" = {
                day = "prefer-light";
                night = "prefer-dark";
              };
            };
          };
        };
      };

    nixosModules.gnome = {
      pkgs,
      lib,
      ...
    }: {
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

      environment.systemPackages = extensions pkgs;
    };
  };
}
