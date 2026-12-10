{
  self,
  inputs,
  ...
}:
let
  name = "desktop";
in
{
  flake = {
    homeModules.${name} =
      {
        osConfig,
        lib,
        pkgs,
        ...
      }:
      {
        imports = with self.homeModules; [
          base
          _1password
          firefox
          ghostty
          gnome
          tailscale
        ];

        homeModules.gnome.enable = lib.mkIf pkgs.stdenv.hostPlatform.isLinux osConfig.services.desktopManager.gnome.enable;
      };

    nixosModules.${name} =
      {
        pkgs,
        lib,
        ...
      }:
      {
        imports =
          with self.nixosModules;
          [
            base
            _1password
            docker
            printing
            shell
            tailscale
          ]
          ++ [
            inputs.home-manager.nixosModules.default
            {
              home-manager.useGlobalPkgs = true;
            }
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
      imports =
        with self.modules.darwin;
        [
          base
          _1password
          firefox
          tailscale
        ]
        ++ [
          inputs.home-manager.darwinModules.default
          {
            home-manager.useGlobalPkgs = true;
          }
        ];
    };
  };
}
