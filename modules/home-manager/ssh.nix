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
        settings =
          let
            servers = [
              "mac-mini"
              "solstheim"
              "riften"
            ];
          in
          lib.mergeAttrsList (
            lib.map (server: {
              "${server}" = {
                ForwardAgent = "yes";
              };
            }) servers
          );
      };
    };
}
