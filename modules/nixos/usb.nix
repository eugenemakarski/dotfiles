# Removable media: mounting USB drives, phones (MTP) and common filesystems.
{
  flake.modules.nixos.usb =
    { pkgs, ... }:
    {
      # Mount service used by file managers and udiskie
      services.udisks2.enable = true;
      # Trash, MTP phones and network mounts in Thunar
      services.gvfs.enable = true;

      boot.supportedFilesystems = [
        "ntfs"
        "exfat"
      ];

      environment.systemPackages = with pkgs; [
        udiskie # automount tray: add `exec-once = udiskie --tray` to hyprland.conf
        exfatprogs
        ntfs3g
        usbutils # lsusb
      ];
    };
}
