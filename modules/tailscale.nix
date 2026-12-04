_: {
  flake = {
    homeModules.tailscale = {
      pkgs,
      lib,
      ...
    }: {
      systemd.user.services.tailscale-systray = {
        Unit = {
          Description = "Tailscale System Tray";
          Documentation = "https://tailscale.com/kb/1597/linux-systray";
          Requires = ["dbus.service"];
          After = ["dbus.service"];
          PartOf = ["default.target"];
        };

        Service = {
          Type = "simple";
          ExecStart = "${lib.getExe' pkgs.tailscale "tailscale systray"}";
        };

        Install = {
          WantedBy = ["default.target"];
        };
      };
    };

    nixosModules.tailscale = {
      services.tailscale.enable = true;
    };

    modules.darwin.tailscale = {
      homebrew.casks = ["tailscale-app"];
    };
  };
}
