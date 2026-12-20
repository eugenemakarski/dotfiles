# Language toolchains. Language servers come from Mason in nvim, except the ones
# that need to know about NixOS itself (clangd, nixd).
{
  flake.modules.nixos.dev =
    { pkgs, ... }:
    {
      # Per-project devShells load on cd
      programs.direnv = {
        enable = true;
        nix-direnv.enable = true;
      };

      environment.sessionVariables.GEM_HOME = "$HOME/.gem";

      environment.systemPackages = with pkgs; [
        # Build basics (also treesitter parsers)
        gcc
        gnumake
        cmake
        pkg-config
        gdb

        # Runtimes
        nodejs
        python3
        ruby
        go

        # Language servers that must come from Nix
        clang-tools # clangd that finds NixOS headers
        nixd
        nixfmt

        # Editor tooling
        tree-sitter
        fzf
        universal-ctags
        shellcheck
      ];
    };
}
