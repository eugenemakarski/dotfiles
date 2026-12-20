{ inputs, config, ... }:
{
  flake.nixosConfigurations.laptop = inputs.nixpkgs.lib.nixosSystem {
    modules = with config.flake.modules.nixos; [
      laptop
      base
      hyprland
      sound
      bluetooth
      usb
      apps
      dev
      docker
    ];
  };

  # Host-specific settings; hardware lives in ./hardware.nix
  flake.modules.nixos.laptop = {
    networking.hostName = "nixos";

    # Wifi/bluetooth/GPU firmware blobs and firmware updates (`fwupdmgr update`)
    hardware.enableRedistributableFirmware = true;
    services.fwupd.enable = true;

    # The first NixOS version installed on this machine. Do not change.
    system.stateVersion = "26.11";
  };
}
