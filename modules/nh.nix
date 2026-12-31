_: {
  flake.modules.generic.nh =
    { config, ... }:
    {
      programs.nh = {
        enable = true;
        flake = "${config.users.users.dennisbejze.home}/Projects/dotfiles";
      };
    };
}
