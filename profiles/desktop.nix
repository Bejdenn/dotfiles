{
  self,
  ...
}:
let
  name = "desktop";
in
{
  flake = {
    modules.homeManager.${name} =
      {
        imports = with self.modules.homeManager; [
          base
          _1password
          firefox
          ghostty
          tailscale
        ];
      };

    modules.nixos.${name} =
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

        environment = {
          # HACK: The eza plugin in zsh cannot reliably apply the aliases
          # if the default ones are not cleared
          shellAliases = {
            l = null;
            ll = null;
            ls = null;
          };
          localBinInPath = true;
          sessionVariables = {
            TERMINAL = "ghostty";
            MANPAGER = "nvim +Man!";
          };

          systemPackages = with pkgs; [
            discord
            ghostty
            libreoffice
            obsidian
            spotify
            gnumake
            libnotify
            man
            wl-clipboard
          ];
        };

        fonts.packages = with pkgs; [
          nerd-fonts.jetbrains-mono
        ];
      };

    modules.darwin.${name} = {
      imports = with self.modules.darwin; [
        base
        _1password
        firefox
        tailscale
      ];
    };
  };
}
