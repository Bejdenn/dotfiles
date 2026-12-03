{self, ...}: let
  name = "base";
  commonPackages = pkgs: (with pkgs;
    [
      bat
      btop
      eza
      fastfetch
      fd
      fzf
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
    ]);
in {
  flake = {
    homeModules.${name}.imports = with self.homeModules; [
      dev
      git
      neovim
      shell
      ssh
    ];

    nixosModules.${name} = {pkgs, ...}: {
      environment.systemPackages =
        (commonPackages pkgs)
        ++ [
          pkgs.gcc
        ];
    };

    darwinModules.${name} = {pkgs, ...}: {
      environment.systemPackages = commonPackages pkgs;
    };
  };
}
