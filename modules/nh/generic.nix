_: {
  flake.modules.generic.nh = _: {
    programs.nh = {
      enable = true;
      flake = "/home/dennisbejze/Projects/dotfiles";
    };
  };
}
