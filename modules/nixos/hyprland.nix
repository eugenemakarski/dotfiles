# Installs Hyprland and its helpers only. The config itself lives in config/hypr.
{ inputs, ... }:
{
  flake.modules.nixos.hyprland =
    { pkgs, ... }:
    {
      # UWSM runs Hyprland as a systemd session, so user services follow graphical-session.target
      programs.hyprland = {
        enable = true;
        withUWSM = true;
      };

      # Password prompts, started with the session instead of exec-once
      systemd.packages = [ pkgs.hyprpolkitagent ];
      systemd.user.services.hyprpolkitagent.wantedBy = [ "graphical-session.target" ];

      services.displayManager.regreet.enable = true;
      services.displayManager.regreet.theme.name = "Adwaita";

      # GTK file pickers for apps that don't use the Hyprland portal
      xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];

      # Battery info and power profiles
      services.upower.enable = true;
      services.power-profiles-daemon.enable = true;

      environment.systemPackages = with pkgs; [
        rofi
        mako
        # wallpaper with transitions: `exec-once = awww-daemon`
        inputs.awww.packages.${pkgs.stdenv.hostPlatform.system}.default
        waybar
        grim
        slurp
        wl-clipboard
        cliphist

        # Session
        hyprlock
        hypridle

        # Hardware keys
        brightnessctl
        playerctl

        # Settings (replaces KDE systemsettings)
        pavucontrol # audio
        networkmanagerapplet # wifi tray + nm-connection-editor
        nwg-look # GTK theme, icons, cursor
        nwg-displays # monitor layout
      ];
    };
}
