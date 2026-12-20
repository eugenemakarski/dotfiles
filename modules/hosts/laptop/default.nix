
{ ... }: {
  imports = [
    ./configuration.nix
    ./hardware-configuration.nix
  ];

  networking.hostName = "nixos";

  time.timeZone = "America/Toronto";

  nixpkgs.hostPlatform = "x86_64-linux";
}

