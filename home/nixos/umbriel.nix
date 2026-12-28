{pkgs, ...}: let
  tomlFormat = pkgs.formats.toml {};
in {
  xdg.configFile."umbriel/config.toml".source = tomlFormat.generate "umbriel-config.toml" {
    general = {
      autostart = ["noctalia"];
      mod_key = "Super";
    };

    layout = {
      mode = "dwindle"; # Closest match to rift's BSP layout
      gap = 3;
    };

    workspaces = {
      back_and_forth = true;
      skip_empty = false;
    };

    # 9 named workspaces (mirrors rift virtual_workspaces)
    workspace = map (n: {name = toString n;}) (pkgs.lib.range 1 9);

    # App rules (mirrors rift app_rules, adjusted for Linux app_ids)
    window_rule = [
      {
        match.app_id = "^neovide$";
        default_floating = true;
      }
      {
        match.app_id = "^Bitwarden$";
        default_floating = true;
      }
      {
        match.app_id = "^(zen|firefox|org\\.mozilla\\.firefox)$";
        default_workspace = "1";
      }
      {
        match.app_id = "^(signal|Signal|org\\.telegram\\.desktop)$";
        default_workspace = "5";
      }
      {
        match.app_id = "^(discord|Discord)$";
        default_workspace = "6";
      }
    ];

    # Keybindings mirroring rift modifier_combinations:
    #   focus            = Ctrl + Super
    #   move             = Ctrl + Shift
    #   workspace        = Ctrl + Alt
    #   display_focus    = Ctrl + Alt + Super
    #   display_win_move = Ctrl + Alt + Shift
    keybinds = {
      # Launch / session / overview
      "Mod+Return" = "spawn ghostty";
      "Mod+Space" = "spawn noctalia msg panel-toggle launcher";
      "Mod+Q" = "window-close";
      "Mod+Shift+E" = "quit";
      "Ctrl+Super+O" = "overview-toggle";

      # Focus
      "Ctrl+Super+H" = "window-focus-left";
      "Ctrl+Super+J" = "window-focus-down";
      "Ctrl+Super+K" = "window-focus-up";
      "Ctrl+Super+L" = "window-focus-right";

      # Movement
      "Ctrl+Shift+H" = "window-move-left";
      "Ctrl+Shift+J" = "window-move-down";
      "Ctrl+Shift+K" = "window-move-up";
      "Ctrl+Shift+L" = "window-move-right";

      # State
      "Ctrl+Shift+Space" = "window-toggle-floating";
      "Ctrl+Shift+F" = "window-toggle-fullscreen";

      # Workspace navigation
      "Ctrl+Alt+1" = "workspace-switch 1";
      "Ctrl+Alt+2" = "workspace-switch 2";
      "Ctrl+Alt+3" = "workspace-switch 3";
      "Ctrl+Alt+4" = "workspace-switch 4";
      "Ctrl+Alt+5" = "workspace-switch 5";
      "Ctrl+Alt+6" = "workspace-switch 6";
      "Ctrl+Alt+7" = "workspace-switch 7";
      "Ctrl+Alt+8" = "workspace-switch 8";
      "Ctrl+Alt+9" = "workspace-switch 9";
      "Ctrl+Alt+J" = "workspace-next";
      "Ctrl+Alt+K" = "workspace-previous";

      # Move window to workspace
      "Ctrl+Shift+1" = "workspace-move-window-to 1";
      "Ctrl+Shift+2" = "workspace-move-window-to 2";
      "Ctrl+Shift+3" = "workspace-move-window-to 3";
      "Ctrl+Shift+4" = "workspace-move-window-to 4";
      "Ctrl+Shift+5" = "workspace-move-window-to 5";
      "Ctrl+Shift+6" = "workspace-move-window-to 6";
      "Ctrl+Shift+7" = "workspace-move-window-to 7";
      "Ctrl+Shift+8" = "workspace-move-window-to 8";
      "Ctrl+Shift+9" = "workspace-move-window-to 9";
    };
  };
}
