_: {
  flake.homeModules.git =
    {
      pkgs,
      lib,
      ...
    }:
    {
      programs.git = {
        enable = true;
        settings = {
          gpg = {
            format = "ssh";
          };
          commit = {
            gpgSign = true;
          };
          user = {
            signingKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIM3aqi63NirsDm9k+epbHFyoshmBN9D+AxylQ2u7PmRF";
            name = "Dennis Bejze";
            email = "git@dennis.bejze.de";
          };
          pull.rebase = true;
        };
      };

      programs.lazygit = {
        enable = true;
        settings = {
          git = {
            overrideGpg = true;
          };
        };
      };
    };
}
