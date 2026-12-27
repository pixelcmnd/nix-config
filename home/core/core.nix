{ pkgs, ... }: {
  # CLI / TUI tools
  home.packages = with pkgs; [
    curl # Command line tool for transferring files with URL syntax
    wget # Tool for retrieving files using HTTP, HTTPS, and FTP
    ripgrep # Utility that combines the usability of The Silver Searcher with the raw speed of grep
    fd # Simple, fast and user-friendly alternative to find
    jq # Lightweight and flexible command-line JSON processor
    imagemagick # Software suite to create, edit, compose, or convert bitmap images
    btop # Monitor of resources
    ffmpeg # Complete, cross-platform solution to record, convert and stream audio and video
    b3sum # BLAKE3 cryptographic hash function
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

    home-manager.enable = true;
  };
}
