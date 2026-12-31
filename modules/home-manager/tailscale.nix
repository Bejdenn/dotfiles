_: {
  flake = {
    modules.homeManager.tailscale =
      {
        pkgs,
        lib,
        ...
      }:
      {
        systemd.user.services.tailscale-systray = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
          Unit = {
            Description = "Tailscale System Tray";
            Documentation = "https://tailscale.com/kb/1597/linux-systray";
            Requires = [ "dbus.service" ];
            After = [ "dbus.service" ];
            PartOf = [ "default.target" ];
          };

          Service = {
            Type = "simple";
            ExecStart = "${lib.getExe' pkgs.tailscale "tailscale systray"}";
          };

          Install = {
            WantedBy = [ "default.target" ];
          };
        };
      };
  };
}
