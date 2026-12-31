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
            "eza"
            "git"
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
