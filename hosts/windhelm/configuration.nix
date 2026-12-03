{
  self,
  inputs,
  ...
}: {
  flake.darwinConfigurations.windhelm = inputs.nix-darwin.lib.darwinSystem {
    modules = [
      self.modules.common
      self.darwinModules.firefox

      ({pkgs, ...}: {
        imports = [
          inputs.home-manager.darwinModules.default
          {
            home-manager.useGlobalPkgs = true;
          }
        ];

        users.users.dennisbejze.home = "/Users/dennisbejze";

        system = {
          primaryUser = "dennisbejze";

          defaults.dock = {
            orientation = "left";
            minimize-to-application = true;
            persistent-apps = [
              {app = "/System/Applications/Apps.app";}
              {app = "/System/Volumes/Preboot/Cryptexes/App/System/Applications/Safari.app";}
              {app = "/System/Applications/Messages.app";}
              {app = "/Applications/Fastmail.app";}
              {app = "/System/Applications/Calendar.app";}
              {app = "/System/Applications/Maps.app";}
              {app = "/System/Applications/Photos.app";}
              {app = "/System/Applications/Reminders.app";}
              {app = "/Applications/Spotify.app";}
              {app = "/Applications/Obsidian.app";}
              {app = "/Applications/Ghostty.app";}
              {app = "/System/Applications/App Store.app";}
              {app = "/System/Applications/System Settings.app";}
            ];
          };
        };

        environment.systemPackages = with pkgs; [
          exiftool
          fdupes
          lazydocker
          mas
          unixtools.watch
        ];

        homebrew = {
          enable = true;
          onActivation.cleanup = "zap";
          brews = [
            "cookcli"
            "czkawka"
            "go-air"
            "ollama"
          ];
          casks = [
            "1password"
            "1password-cli"
            "anki"
            "appcleaner"
            "blender"
            "chatgpt"
            "codex"
            "connectmenow"
            "discord"
            "docker-desktop"
            "fastmail"
            "firefox"
            "ghostty"
            "handbrake-app"
            "hp-easy-start"
            "jellyfin"
            "localsend"
            "makemkv"
            "musicbrainz-picard"
            "naps2"
            "obsidian"
            "openlogi"
            "rectangle"
            "roblox"
            "rustdesk"
            "sanesidebuttons"
            "signal"
            "skim"
            "spotify"
            "steam"
            "synology-drive"
            "tailscale-app"
            "upscayl"
            "utm"
            "xld"
          ];
        };

        home-manager.users.dennisbejze = self.homeModules.windhelmModule;

        # Necessary for using flakes on this system.
        nix.settings.experimental-features = "nix-command flakes";

        # Set Git commit hash for darwin-version.
        system.configurationRevision = self.rev or self.dirtyRev or null;

        # Used for backwards compatibility, please read the changelog before changing.
        # $ darwin-rebuild changelog
        system.stateVersion = 6;

        # The platform the configuration will be used on.
        nixpkgs.hostPlatform = "aarch64-darwin";
      })
    ];
  };
}
