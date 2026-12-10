{ self, inputs, ... }:
let
  name = "base";
  commonPackages =
    pkgs:
    (
      with pkgs;
      [
        bat
        btop
        eza
        fastfetch
        fd
        fzf
        git
        gum
        imagemagick
        jq
        jqp
        just
        pandoc
        ripgrep
        sqlite
        tealdeer
        unzip
        wget
      ]
      # TODO: Remove global language tools in favor of devShells
      ++ [
        cargo
        go
        nodejs_latest
        pnpm
        python3
        rustc
        texliveFull
        uv
      ]
    );
in
{
  flake = {
    homeModules.${name} = {
      imports = with self.homeModules; [
        git
        neovim
        shell
        ssh
      ];

      home.stateVersion = "25.11";

      programs.home-manager.enable = true;
    };

    nixosModules.${name} = { pkgs, ... }: {
      imports =
        with self.modules.generic;
        [
          devenv
          nh
        ]
        ++ [ inputs.nvim.modules.generic.nvim ]
        ++ [
          inputs.home-manager.nixosModules.default
          {
            home-manager.useGlobalPkgs = true;
          }
        ];

      environment.systemPackages = (commonPackages pkgs) ++ [
        pkgs.gcc
      ];

      boot = {
        loader.systemd-boot.enable = true;
        loader.efi.canTouchEfiVariables = true;
      };

      networking.networkmanager.enable = true;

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

      i18n = {
        defaultLocale = "en_US.UTF-8";

        extraLocaleSettings = {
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
      };

      users.users.dennisbejze = {
        isNormalUser = true;
        description = "Dennis Bejze";
        extraGroups = [
          "networkmanager"
          "wheel"
        ];
      };

      nixpkgs.config.allowUnfree = true;

      system.stateVersion = "25.11";
    };

    modules.darwin.${name} = { pkgs, ... }: {
      imports =
        with self.modules.generic;
        [
          devenv
          nh
        ]
        ++ [ inputs.nvim.modules.generic.nvim ]
        ++ [
          inputs.home-manager.darwinModules.default
          {
            home-manager.useGlobalPkgs = true;
          }
        ];

      environment.systemPackages = commonPackages pkgs;
    };
  };
}
