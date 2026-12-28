{
  lib,
  pkgs,
  ...
}: {
  programs.ghostty = {
    enable = true;
    package =
      if pkgs.stdenv.hostPlatform.isDarwin
      then pkgs.ghostty-bin
      else pkgs.ghostty;

    settings =
      {
        theme = "Gruvbox Dark";
        font-family = "JetBrainsMono Nerd Font Mono";
        font-size = 14;
        background-opacity = 0.9;

        keybind = [
          "global:ctrl+super+enter=new_window"
        ];
      }
      // lib.optionalAttrs pkgs.stdenv.hostPlatform.isDarwin {
        background-blur = "macos-glass-regular";
        macos-option-as-alt = "left";
        macos-icon = "holographic";
      };

    enableBashIntegration = true;
    enableZshIntegration = true;
  };
}
