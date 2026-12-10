_: {
  flake.homeModules.ssh =
    {
      pkgs,
      lib,
      ...
    }:
    {
      programs.ssh = {
        enable = true;
        enableDefaultConfig = false;
        settings = {
          "mac-mini" = {
            ForwardAgent = "yes";
          };
        };
      };
    };
}
