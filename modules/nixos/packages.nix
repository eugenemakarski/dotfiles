{
  flake.modules.nixos.desktop =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        discord

        # Multimedia
        ffmpeg
        ffmpegthumbnailer
      ];
    };
}{
  flake.modules.nixos.desktop =
    { pkgs, ... }:
    {

      environment.systemPackages = with pkgs; [
        discord

        # Multimedia
        ffmpeg
        ffmpegthumbnailer
      ];
    };
}
