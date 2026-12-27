{ pkgs, ... }:
let
  cspellConfigPath =
    if pkgs.stdenv.isDarwin then
      "Library/Preferences/cspell/cspell.json"
    else
      ".config/cspell/cspell.json";

  prettierLanguages = [
    "JavaScript"
    "TSX"
    "TypeScript"
    "HTML"
    "CSS"
    "SCSS"
    "LESS"
    "Vue"
    "GraphQL"
    "JSON"
    "JSONC"
    "YAML"
    "Markdown"
  ];

  prettierSettings = {
    format_on_save = "on";
    formatter.external = {
      command = "prettier";
      arguments = [
        "--stdin-filepath"
        "{buffer_path}"
      ];
    };
  };

  clangFormatSettings = {
    formatter.external = {
      command = "clang-format";
      arguments = [
        "--assume-filename"
        "{buffer_path}"
      ];
    };
  };

  shfmtSettings = {
    format_on_save = "on";
    formatter.external = {
      command = "shfmt";
      arguments = [
        "--filename"
        "{buffer_path}"
        "--indent"
        "2"
        "-ci"
        "-sr"
      ];
    };
  };
in
{
  home.file."${cspellConfigPath}".text = builtins.toJSON {
    language = "en-GB,ru,es-es";
  };

  programs.zed-editor = {
    enable = true;
    defaultEditor = false;

    extensions = [
      "biome"
      "cspell"
      "depsy-lsp"
      "graphql"
      "java"
      "less"
      "markdown-oxide"
      "nix"
      "scss"
      "slint"
      "todo-highlight-language-server"
      "toml"
      "vue"
    ];

    extraPackages = with pkgs; [
      bash-language-server
      biome
      clang
      clang-tools
      jdk25
      jdt-language-server
      markdown-oxide
      nixd
      nixfmt
      nodejs_latest
      lldb
      prettier
      pyright
      python3
      python3Packages.debugpy
      ruff
      rustup
      shfmt
      shellcheck
      taplo
      typescript-language-server
    ];

    userSettings = {
      theme = {
        mode = "dark";
        dark = "Gruvbox Dark";
        light = "Gruvbox Light";
      };

      vim_mode = true;
      relative_line_numbers = "enabled";
      cursor_blink = false;
      current_line_highlight = "line";
      vertical_scroll_margin = 8;
      scroll_beyond_last_line = "off";
      buffer_font_family = "JetBrainsMono NF";
      buffer_font_size = 14;
      tab_size = 2;
      hard_tabs = false;
      format_on_save = "on";
      restore_on_startup = "empty_tab";
      inlay_hints.enabled = true;
      indent_guides.enabled = true;
      which_key.enabled = true;
      which_key.delay_ms = 350;
      project_panel.dock = "left";
      terminal.dock = "bottom";

      vim = {
        default_mode = "normal";
        use_system_clipboard = "always";
        use_smartcase_find = true;
        use_regex_search = true;
        toggle_relative_line_numbers = true;
        cursor_shape = {
          normal = "block";
          replace = "underline";
          visual = "block";
          insert = "bar";
        };
      };

      languages =
        (builtins.listToAttrs (
          map (name: {
            inherit name;
            value = prettierSettings;
          }) prettierLanguages
        ))
        // {
          JavaScript = prettierSettings // {
            language_servers = [
              "typescript-language-server"
              "biome"
              "!vtsls"
              "..."
            ];
          };

          TypeScript = prettierSettings // {
            language_servers = [
              "typescript-language-server"
              "biome"
              "!vtsls"
              "..."
            ];
          };

          TSX = prettierSettings // {
            language_servers = [
              "typescript-language-server"
              "biome"
              "!vtsls"
              "..."
            ];
          };

          Python = {
            language_servers = [
              "pyright"
              "ruff"
              "!basedpyright"
            ];
            formatter.language_server.name = "ruff";
          };

          Nix = {
            language_servers = [
              "nixd"
              "!nil"
            ];
            formatter.external.command = "nixfmt";
          };

          Rust.formatter.language_server.name = "rust-analyzer";
          C = clangFormatSettings;
          "C++" = clangFormatSettings;

          Bash = shfmtSettings // {
            language_servers = [ "bash-language-server" ];
          };
          "Shell Script" = shfmtSettings;

          Java.language_servers = [ "jdtls" ];
        };

      lsp.rust-analyzer.initialization_options.check.command = "clippy";

      lsp.nixd.settings.nixd.nixpkgs.expr = "import <nixpkgs> { }";

      lsp.jdtls.settings.java_home = "${pkgs.jdk25}";
    };

    userKeymaps = [
      {
        context = "VimControl && !menu";
        bindings = {
          "ctrl-s" = "workspace::Save";
          "ctrl-h" = "workspace::ActivatePaneLeft";
          "ctrl-j" = "workspace::ActivatePaneDown";
          "ctrl-k" = "workspace::ActivatePaneUp";
          "ctrl-l" = "workspace::ActivatePaneRight";

          "space e" = "project_panel::ToggleFocus";
          "space f f" = "file_finder::Toggle";
          "space f g" = "project_search::ToggleFocus";
          "space f s" = "project_symbols::Toggle";
          "space f k" = "zed::OpenKeymap";

          "space b p" = "pane::ActivatePrevItem";
          "space b n" = "pane::ActivateNextItem";
          "space b d" = "pane::CloseActiveItem";
          "space b o" = "pane::CloseOtherItems";

          "space c f" = "editor::Format";
          "space c a" = "editor::ToggleCodeActions";
          "space c r" = "editor::Rename";

          "space d d" = "diagnostics::Deploy";
          "space d n" = "editor::GoToDiagnostic";
          "space d p" = "editor::GoToPreviousDiagnostic";

          "space g s" = "git::StageAndNext";
          "space g r" = "git::Restore";
          "space g b" = "git::Blame";

          "space t t" = "terminal_panel::Toggle";

          "space w s" = "pane::SplitDown";
          "space w v" = "pane::SplitRight";
          "space w m" = "workspace::ToggleZoom";
          "space w c" = "pane::CloseActiveItem";
        };
      }
      {
        context = "Editor && vim_mode == insert";
        bindings = {
          "j k" = "vim::NormalBefore";
        };
      }
    ];
  };
}
