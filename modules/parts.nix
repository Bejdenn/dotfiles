{ inputs, lib, ... }:
{
  imports = [
    inputs.flake-parts.flakeModules.modules
    inputs.home-manager.flakeModules.home-manager
  ];

  options.username = lib.mkOption {
    type = lib.types.str;
    description = "Name of the primary user account on every host.";
  };

  config = {
    username = "dennisbejze";

    systems = [
      "aarch64-darwin"
      "aarch64-linux"
      "x86_64-linux"
    ];
  };
}
