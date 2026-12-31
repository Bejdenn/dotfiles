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
  flake.darwinConfigurations.windhelm = inputs.nix-darwin.lib.darwinSystem {
    modules = [
      self.modules.darwin.desktop

      ({ pkgs, ... }: {
        users.users.${username}.home = "/Users/${username}";

        system = {
          primaryUser = username;

          defaults.dock = {
            orientation = "left";
            minimize-to-application = true;
            persistent-apps = [
              { app = "/System/Applications/Apps.app"; }
              { app = "/System/Volumes/Preboot/Cryptexes/App/System/Applications/Safari.app"; }
              { app = "/System/Applications/Messages.app"; }
              { app = "/Applications/Fastmail.app"; }
              { app = "/System/Applications/Calendar.app"; }
              { app = "/System/Applications/Maps.app"; }
              { app = "/System/Applications/Photos.app"; }
              { app = "/System/Applications/Reminders.app"; }
              { app = "/Applications/Spotify.app"; }
              { app = "/Applications/Obsidian.app"; }
              { app = "/Applications/Ghostty.app"; }
              { app = "/System/Applications/App Store.app"; }
              { app = "/System/Applications/System Settings.app"; }
            ];
          };
        };

        environment.systemPackages = with pkgs; [
          immich-cli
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
            "anki"
            "appcleaner"
            "blender"
            "claude"
            "claude-code"
            "connectmenow"
            "discord"
            "docker-desktop"
            "fastmail"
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
            "upscayl"
            "utm"
            "xld"
          ];
        };

        home-manager.users.${username} = self.homeModules.desktop;

        nix.settings.experimental-features = "nix-command flakes";

        system.configurationRevision = self.rev or self.dirtyRev or null;

        system.stateVersion = 6;

        nixpkgs.hostPlatform = "aarch64-darwin";
      })
    ];
  };
}
