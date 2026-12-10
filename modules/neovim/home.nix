{ inputs, ... }: {
  flake.homeModules.neovim =
    {
      config,
      pkgs,
      lib,
      ...
    }:
    {
      imports = [ inputs.nvim.homeModules.nvim ];
    };
}
