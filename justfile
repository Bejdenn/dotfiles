default: switch

[macos]
upgrade:
    nh darwin switch -u --commit-lock-file
    brew update && brew upgrade
    brew services restart ollama

[linux]
upgrade:
    nh os switch -u --commit-lock-file

[macos]
switch:
    nh darwin switch

[linux]
switch:
    nh os switch

gc:
    nh clean all --keep 5 --keep-since 7d

fmt:
    nix fmt

# Check formatting and evaluate all hosts
check:
    nix flake check
    nix eval --raw .#darwinConfigurations.windhelm.config.system.build.toplevel.drvPath
