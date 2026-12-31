_: {
  flake.modules.homeManager.docker = {
    programs.zsh.oh-my-zsh.plugins = [
      "docker"
      "docker-compose"
    ];
  };
}
