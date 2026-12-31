_: {
  flake.modules.homeManager.shell =
    {
      config,
      pkgs,
      lib,
      ...
    }:
    {
      programs.zsh = {
        enable = true;
        dotDir = "${config.xdg.configHome}/zsh";
        oh-my-zsh = {
          enable = true;
          plugins = [
            "eza"
            "git"
          ]
          ++ lib.lists.optionals pkgs.stdenv.hostPlatform.isDarwin [
            "brew"
            "docker"
            "docker-compose"
          ];
        };
      };

      home.sessionPath = [
        "$HOME/.cargo/bin"
        "$HOME/.local/bin"
        "$HOME/go/bin"
      ];

      programs.starship = {
        enable = true;
        enableZshIntegration = true;
        enableBashIntegration = true;
        presets = [ "bracketed-segments" ];
      };
    };
}
