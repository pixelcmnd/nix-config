{ pkgs, ... }: {
  programs.ghostty = {
    enable = true;
    package = pkgs.ghostty-bin;

    settings = {
      theme = "Gruvbox Dark";
      font-family = "JetBrainsMono Nerd Font Mono";
      font-size = 14;
      background-opacity = 0.9;
      background-blur = "macos-glass-regular";

      macos-option-as-alt = "left";
      macos-icon = "holographic";
      keybind = [
        "global:ctrl+super+enter=new_window"
      ];
    };

    enableBashIntegration = true;
    enableZshIntegration = true;
  };
}
