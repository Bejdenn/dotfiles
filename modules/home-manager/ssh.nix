_: {
  flake.modules.homeManager.ssh =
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
            ]
            (_: {
              ForwardAgent = "yes";
            });
      };
    };
}
