{ pkgs, lib, ... }:

{
  # dev utils / compilers / programming langs etc.
  home.packages = with pkgs; [
    # nix related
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
    nixfmt # Nix formatter
    nixfmt-tree # Format all Nix files in a project with treefmt
    statix # Lints and suggestions for the nix programming language
    codespell # Find common spelling mistakes in source code and prose

    # Java
    jdk25 # Current JDTLS releases require Java 25 or newer
    jdt-language-server

    # Python
    python3 # High-level dynamically-typed programming language
    pyright # Python language server
    python3Packages.debugpy # Python Debug Adapter Protocol implementation
    ruff # Extremely fast Python linter and code formatter
    uv # Extremely fast Python package installer and resolver, written in Rust

    # JavaScript / TypeScript
    typescript-language-server
    prettier
    nodejs
    biome # Toolchain of the web

    # llvm/clang
    llvm
    clang # C/C++ compiler and language-family frontend for LLVM
    clang-tools # Standalone command line tools for C++ development
    lldb # Next-generation high-performance debugger

    # lua
    lua5_5 # Powerful, fast, lightweight, embeddable scripting language
    luarocks # A package manager for Lua modules.
    (lib.lowPrio luajit) # High-performance JIT compiler for Lua 5.1

    # Misc
    rustup # Rust toolchain installer
    go # Go Programming language
    markdown-oxide # Language server for Markdown
    taplo # TOML toolkit written in Rust
    just # Handy way to save and run project-specific commands
    tree-sitter # Parser generator tool and an incremental parsing library
    opencode
    protobuf # Google's data interchange format
    cmake
    gnumake
    ninja

    # Shell
    bash-language-server # Bash language server used by Zed
    shellcheck # Shell script analysis tool
    shfmt # Shell parser and formatter

    # Graphics
    mesa # Open source 3D graphics library
  ];
}
