_: {
  flake.modules.homeManager.shell =
    { config, ... }:
    {
      programs.zsh = {
        enable = true;
        dotDir = "${config.xdg.configHome}/zsh";
        oh-my-zsh = {
          enable = true;
          plugins = [
            "git"
          ];
        };
      };

      programs.eza = {
        enable = true;
        enableZshIntegration = true;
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
