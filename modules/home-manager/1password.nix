_: {
  flake.homeModules._1password = { pkgs, lib, ... }: {
    programs.git = {
      settings = {
        gpg = {
          format = "ssh";
        };
        "gpg \"ssh\"" = {
          program =
            if pkgs.stdenv.hostPlatform.isLinux then
              "${lib.getExe' pkgs._1password-gui "op-ssh-sign"}"
            else
              "/Applications/1Password.app/Contents/MacOS/op-ssh-sign";
        };
        commit = {
          gpgSign = true;
        };
      };
    };

    programs.ssh = {
      settings =
        if pkgs.stdenv.hostPlatform.isDarwin then
          {
            "Match host * exec \"test -z $SSH_TTY\"" = {
              IdentityAgent = "\"~/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock\"";
            };
          }
        else
          {
            "*" = {
              IdentityAgent = "~/.1password/agent.sock";
            };
          };
    };

  };
}
