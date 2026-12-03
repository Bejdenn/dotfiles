{
  self,
  inputs,
  ...
}: let
  name = "desktop";
in {
  flake = {
    homeModules.${name} = {
      imports = with self.homeModules; [
        base
        firefox
        ghostty
        gnome
        tailscale
      ];

      home.stateVersion = "25.11";

      programs.home-manager.enable = true;
    };

    nixosModules.${name} = {
      pkgs,
      lib,
      ...
    }: {
      imports = with self.nixosModules;
        [
          base
          docker
          gnome
          printing
          tailscale
        ]
        ++ [
          inputs.home-manager.nixosModules.default
          {
            home-manager.useGlobalPkgs = true;
          }
        ];

      networking = {
        networkmanager.enable = true;
        firewall.allowedTCPPorts = [];
        firewall.allowedUDPPorts = [];
      };
      nix = {
        settings.experimental-features = [
          "nix-command"
          "flakes"
        ];

        gc = {
          automatic = true;
          dates = "weekly";
          options = "--delete-older-than 7d";
        };
      };

      time.timeZone = "Europe/Berlin";

      i18n.defaultLocale = "en_US.UTF-8";

      i18n.extraLocaleSettings = {
        LC_ADDRESS = "de_DE.UTF-8";
        LC_IDENTIFICATION = "de_DE.UTF-8";
        LC_MEASUREMENT = "de_DE.UTF-8";
        LC_MONETARY = "de_DE.UTF-8";
        LC_NAME = "de_DE.UTF-8";
        LC_NUMERIC = "de_DE.UTF-8";
        LC_PAPER = "de_DE.UTF-8";
        LC_TELEPHONE = "de_DE.UTF-8";
        LC_TIME = "en_US.UTF-8";
      };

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

      console.keyMap = "us";

      security.rtkit.enable = true;

      users.users.dennisbejze = {
        isNormalUser = true;
        description = "Dennis Bejze";
        extraGroups = [
          "networkmanager"
          "wheel"
        ];
        shell = pkgs.zsh;
      };

      programs = {
        zsh.enable = true;
        _1password.enable = true;
        _1password-gui = {
          enable = true;
          polkitPolicyOwners = ["dennisbejze"];
        };
        nix-ld = {
          enable = true;
          libraries = with pkgs; [
            icu
          ];
        };
        localsend.enable = true;
      };

      nixpkgs.config.allowUnfree = true;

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
          _1password-cli
          _1password-gui
          discord
          ghostty
          libreoffice
          obsidian
          spotify
          git
          gnumake
          libnotify
          man
          wl-clipboard
        ];
      };

      fonts.packages = with pkgs; [
        nerd-fonts.jetbrains-mono
      ];

      system.stateVersion = "25.11";
    };

    darwinModules.${name} = {
      imports = with self.darwinModules;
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
