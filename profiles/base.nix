{
  self,
  inputs,
  config,
  ...
}:
let
  inherit (config) username;
  name = "base";
  commonPackages =
    pkgs:
    (with pkgs; [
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
    ]);
in
{
  flake.modules = {
    homeManager.${name} = {
      imports = with self.modules.homeManager; [
        git
        neovim
        shell
        ssh
      ];

      home.stateVersion = "25.11";

      programs.home-manager.enable = true;
    };

    nixos.${name} = { pkgs, ... }: {
      imports =
        with self.modules.generic;
        [
          devenv
          nh
          nix-settings
        ]
        ++ [
          inputs.home-manager.nixosModules.default
          {
            home-manager.useGlobalPkgs = true;
          }
        ]
        ++ (with self.modules.nixos; [ shell ]);

      home-manager.users.${username}.imports = [ self.modules.homeManager.base ];

      environment.systemPackages = (commonPackages pkgs) ++ [
        pkgs.gcc
      ];

      boot = {
        loader.systemd-boot.enable = true;
        loader.efi.canTouchEfiVariables = true;
      };

      networking.networkmanager.enable = true;

      nix = {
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

      users.users.${username} = {
        isNormalUser = true;
        description = "Dennis Bejze";
        extraGroups = [
          "networkmanager"
          "wheel"
        ];
        shell = pkgs.zsh;
      };

      nixpkgs.config.allowUnfree = true;

      system.stateVersion = "25.11";
    };

    darwin.${name} = { pkgs, ... }: {
      imports =
        with self.modules.generic;
        [
          devenv
          nh
          nix-settings
        ]
        ++ [
          inputs.home-manager.darwinModules.default
          {
            home-manager.useGlobalPkgs = true;
          }
        ];

      environment.systemPackages = commonPackages pkgs;

      home-manager.users.${username}.imports = [ self.modules.homeManager.base ];

      homebrew = {
        enable = true;
        onActivation.cleanup = "zap";
      };
    };
  };

}
