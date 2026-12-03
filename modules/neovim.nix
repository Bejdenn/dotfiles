_: {
  flake.homeModules.neovim = {
    config,
    pkgs,
    lib,
    ...
  }: {
    programs.neovim = {
      enable = true;
      defaultEditor = true;
      sideloadInitLua = true;
      withRuby = false;
      withPython3 = false;
    };

    programs.lazygit.enable = true;

    xdg.desktopEntries = lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
      nvim = {
        name = "Neovim";
        genericName = "Text Editor";
        comment = "Edit text files";
        exec = "nvim %F";
        terminal = true;
        type = "Application";
        icon = "nvim";
        categories = [
          "Utility"
          "TextEditor"
          "Development"
        ];
        startupNotify = false;
        mimeType = [
          "text/english"
          "text/plain"
          "text/x-makefile"
          "text/x-c++hdr"
          "text/x-c++src"
          "text/x-chdr"
          "text/x-csrc"
          "text/x-java"
          "text/x-moc"
          "text/x-pascal"
          "text/x-tcl"
          "text/x-tex"
          "application/x-shellscript"
          "text/x-c"
          "text/x-c++"
        ];
      };
    };
  };
}
