{ inputs, ... }:
{
  flake.modules.homeManager.neovim = inputs.nvim.homeModules.nvim;
}
