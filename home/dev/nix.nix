{pkgs, ...}: {
  # Nix development utilities, linters, formatters, and LSP
  home.packages = with pkgs; [
    nixpkgs-review # Build packages affected by Nixpkgs pull requests
    nix-update # Update package versions and source hashes
    nix-init # Generate package expressions from source URLs
    nix-prefetch-git # Prefetch Git sources and calculate their hashes
    nix-prefetch-github # Prefetch GitHub sources and calculate their hashes
    nix-output-monitor # Display build progress with nom
    nix-tree # Explore store dependency trees
    nix-diff # Explain differences between derivations
    deadnix # Find and remove unused code in .nix source files
    nixd # Feature-rich Nix language server interoperating with C++ nix
    alejandra # Uncompromising Nix code formatter
    statix # Lints and suggestions for the nix programming language
    codespell # Find common spelling mistakes in source code and prose
  ];
}
