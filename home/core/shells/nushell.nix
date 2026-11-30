{ pkgs, ... }: {
  programs.nushell = {
    enable = true;

    settings = {
      show_banner = false;
      edit_mode = "vi";
      cursor_shape = {
        vi_insert = "line";
        vi_normal = "block";
      };

      completions.external = {
        enable = true;
        max_results = 200;
      };
      completions.algorithm = "fuzzy";

      keybindings = [
        {
          name = "search_history";
          modifier = "control";
          keycode = "char_r";
          mode = [
            "vi_insert"
            "vi_normal"
          ];
          event.send = "searchhistory";
        }
        {
          name = "accept_history_hint";
          modifier = "control";
          keycode = "char_n";
          mode = "vi_insert";
          event.send = "historyhintcomplete";
        }
      ];
    };

    plugins = [
      pkgs.nushellPlugins.gstat
      pkgs.nushellPlugins.formats
      pkgs.nushellPlugins.skim
    ];
  };

  home.shell.enableNushellIntegration = true;
}
