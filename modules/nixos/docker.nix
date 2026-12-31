_: {
  flake.modules.nixos.docker =
    {
      pkgs,
      lib,
      ...
    }:
    {
      virtualisation.docker = {
        enable = false;

        rootless = {
          enable = true;
          setSocketVariable = true;
        };
      };

      boot.kernel.sysctl = {
        "net.ipv4.ip_forward" = 1;
      };

      environment.systemPackages = with pkgs; [
        lazydocker
      ];
    };
}
