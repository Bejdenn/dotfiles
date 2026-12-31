_: {
  flake.homeModules.ssh =
    { lib, ... }:
    {
      programs.ssh = {
        enable = true;
        enableDefaultConfig = false;
        settings =
          lib.genAttrs
            [
              "mac-mini"
              "solstheim"
              "riften"
            ]
            (_: {
              ForwardAgent = "yes";
            });
      };
    };
}
