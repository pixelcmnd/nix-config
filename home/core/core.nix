{pkgs, ...}: {
  # CLI / TUI tools
  home.packages = with pkgs; [
    curl # Command line tool for transferring files with URL syntax
    wget # Tool for retrieving files using HTTP, HTTPS, and FTP
    ripgrep # Utility that combines the usability of The Silver Searcher with the raw speed of grep
    fd # Simple, fast and user-friendly alternative to find
    jq # Lightweight and flexible command-line JSON processor
    btop # Monitor of resources
    b3sum # BLAKE3 cryptographic hash function
    p7zip-rar # New p7zip fork with additional codecs and improvements
    aria2 # Lightweight, multi-protocol, multi-source, command-line download utility
    fastfetch # Actively maintained, feature-rich and performance oriented, neofetch like system information tool
    bat # Cat(1) clone with syntax highlighting and Git integration
  ];

  programs = {
    # A command-line fuzzy finder
    fzf = {
      enable = true;
      # fzf's Nushell completer uses the deprecated positional completer API.
      enableNushellIntegration = false;
      historyWidget.command = "";
    };

    # very fast version of tldr in Rust
    tealdeer = {
      enable = true;
      enableAutoUpdates = true;
      settings = {
        display = {
          compact = false;
          use_pager = true;
        };
        updates = {
          auto_update = true;
          auto_update_interval_hours = 720;
        };
      };
    };

    # zoxide is a smarter cd command, inspired by z and autojump.
    zoxide = {
      enable = true;
      enableBashIntegration = true;
      enableZshIntegration = true;
      enableNushellIntegration = true;
    };

    # Carapace, a multi-shell multi-command argument completer.
    carapace = {
      enable = true;
      enableBashIntegration = true;
      enableZshIntegration = true;
      enableNushellIntegration = true;
    };

    nix-index = {
      enable = true;
      enableBashIntegration = true;
      enableZshIntegration = true;
    };

    home-manager.enable = true;
  };
}
