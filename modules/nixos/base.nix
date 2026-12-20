{
  flake.modules.nixos.base = {
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    networking.networkmanager.enable = true;

    time.timeZone = "America/Toronto";

    i18n.defaultLocale = "en_US.UTF-8";

    services.xserver.xkb = {
      layout = "us";
      variant = "";
    };

    users.users.eug = {
      isNormalUser = true;
      description = "eug";
      extraGroups = [
        "networkmanager"
        "wheel"
      ];
    };

    nixpkgs.config.allowUnfree = true;

    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];

    # `nh os switch .` instead of nixos-rebuild; weekly cleanup of old generations
    programs.nh = {
      enable = true;
      clean.enable = true;
      clean.extraArgs = "--keep-since 7d --keep 5";
    };

    # Lets prebuilt binaries (LSP servers, downloaded tools) find their libraries
    programs.nix-ld.enable = true;

    programs.fish.enable = true;
    programs.zoxide = {
      enable = true;
      enableFishIntegration = true;
    };
  };
}
