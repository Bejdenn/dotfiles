_: {
  flake.homeModules.ghostty =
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
          theme = "light:Catppuccin Frappe,dark:Catppuccin Mocha";
          window-padding-x = 8;
          window-padding-y = 8;
        }
        // lib.optionalAttrs pkgs.stdenv.hostPlatform.isDarwin {
          macos-option-as-alt = "left";
        };
      }
      // lib.optionalAttrs pkgs.stdenv.hostPlatform.isDarwin { package = null; };

      xdg = {
        enable = true;
        terminal-exec = {
          enable = pkgs.stdenv.hostPlatform.isLinux;
          settings = {
            default = [
              "ghostty.desktop"
            ];
          };
        };
      };
    };
}
