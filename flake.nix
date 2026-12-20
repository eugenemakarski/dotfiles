
{
  description = "My NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    flake-parts.url = "github:hercules-ci/flake-parts";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        ./modules/hosts
        # ./modules
        inputs.home-manager.flakeModules.home-manager
      ];

      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];

      perSystem = { pkgs, ... }: {
        # Custom packages
        # packages.my-package = pkgs.callPackage ./packages/my-package.nix {};

        # Development shells
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            git
            nixfmt
          ];
        };

        # Nix formatter
        formatter = pkgs.nixfmt;
      };
    };
}

