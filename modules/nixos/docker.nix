{
  flake.modules.nixos.docker = {
    # Includes `docker compose`
    virtualisation.docker.enable = true;

    # Run docker without sudo (the docker group is effectively root)
    users.users.eug.extraGroups = [ "docker" ];
  };
}
