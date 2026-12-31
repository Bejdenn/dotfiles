_: {
  flake.modules.homeManager.ai = { pkgs, lib, ... }: {
    programs.claude-code = {
      enable = true;
    }
    // lib.optionalAttrs pkgs.stdenv.hostPlatform.isDarwin { package = null; };
  };
}
