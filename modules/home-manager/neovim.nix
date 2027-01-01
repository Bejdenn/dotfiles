{ inputs, ... }:
{
  flake.modules.homeManager.neovim = {
    imports = [ inputs.nvim.homeModules.nvim ];
    home.sessionVariables.MANPAGER = "nvim +Man!";
  };
}
