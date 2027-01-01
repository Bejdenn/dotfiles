{
  self,
  config,
  ...
}:
let
  inherit (config) username;
  name = "desktop";
in
{
  flake.modules = {
    homeManager.${name} = {
      imports = with self.modules.homeManager; [
        _1password
        ai
        firefox
        ghostty
        tailscale
      ];
    };

    nixos.${name} =
      {
        pkgs,
        lib,
        ...
      }:
      {
        imports = with self.modules.nixos; [
          base
          _1password
          docker
          printing
          tailscale
        ];

        home-manager.users.${username}.imports = [ self.modules.homeManager.${name} ];

        services = {
          xserver = {
            enable = true;
            excludePackages = with pkgs; [
              xterm
            ];
            xkb = {
              layout = "us";
            };
          };

          pulseaudio.enable = false;
          pipewire = {
            enable = true;
            alsa.enable = true;
            alsa.support32Bit = true;
            pulse.enable = true;
          };
        };

        security.rtkit.enable = true;

        programs.localsend.enable = true;

        environment.systemPackages = with pkgs; [
          discord
          gnumake
          libnotify
          libreoffice
          obsidian
          spotify
          wl-clipboard
        ];

        fonts.packages = with pkgs; [
          nerd-fonts.jetbrains-mono
        ];
      };

    darwin.${name} = {
      imports = with self.modules.darwin; [
        base
        _1password
        ai
        docker
        firefox
        tailscale
      ];

      home-manager.users.${username}.imports = [ self.modules.homeManager.${name} ];
    };
  };

}
