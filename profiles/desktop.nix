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
            docker
            gnome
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

        users.users.dennisbejze = {
          isNormalUser = true;
          description = "Dennis Bejze";
          extraGroups = [
            "networkmanager"
            "wheel"
          ];
          shell = lib.mkForce pkgs.zsh;
        };

        programs = {
          _1password.enable = true;
          _1password-gui = {
            enable = true;
            polkitPolicyOwners = [ "dennisbejze" ];
          };
          localsend.enable = true;
        };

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
