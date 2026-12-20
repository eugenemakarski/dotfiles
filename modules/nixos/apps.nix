{
  flake.modules.nixos.apps =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        # CLI
        fd
        git
        neovim
        ripgrep
        unzip
        wget

        # Desktop
        brave
        discord
        kitty
        librewolf

        # Multimedia
        ffmpeg
        ffmpegthumbnailer
      ];

      # File manager; the module also enables xfconf so its settings persist
      programs.thunar.enable = true;
      # Thumbnails in Thunar
      services.tumbler.enable = true;

      fonts.packages = with pkgs; [
        fira-code
        fira-code-symbols
        nerd-fonts.fira-code # icons for waybar/rofi
        noto-fonts
        noto-fonts-color-emoji
      ];
    };
}
