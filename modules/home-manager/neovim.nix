{ inputs, ... }:
{
  flake.homeModules.neovim = inputs.nvim.homeModules.nvim;
}
