_: {
  flake.modules.homeManager.ghostty =
    {
      pkgs,
      lib,
      ...
    }:
    {
      programs.ghostty = {
        enable = true;
        enableZshIntegration = true;
        settings = {
          theme = "Catppuccin Mocha";
          window-padding-x = 8;
          window-padding-y = 8;
        }
        // lib.optionalAttrs pkgs.stdenv.hostPlatform.isDarwin {
          macos-option-as-alt = "left";
        };
      }
      // lib.optionalAttrs pkgs.stdenv.hostPlatform.isDarwin { package = null; };

      home.sessionVariables = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
        TERMINAL = "ghostty";
      };

      xdg = {
        enable = true;
        terminal-exec = {
          enable = pkgs.stdenv.hostPlatform.isLinux;
          settings = {
            default = [
              "com.mitchellh.ghostty.desktop"
            ];
          };
        };
      };
    };
}
