{
  systems = [
    "x86_64-linux"
    "aarch64-linux"
  ];

  perSystem =
    { pkgs, ... }:
    {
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
}
