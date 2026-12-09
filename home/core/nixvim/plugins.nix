{
  plugins = {
    web-devicons.enable = true;
    lualine.enable = true;
    gitsigns.enable = true;
    flash.enable = true;
    smart-splits.enable = true;
    telescope.enable = true;

    which-key = {
      enable = true;
      settings = {
        preset = "helix";
        spec = [
          {
            __unkeyed-1 = "<leader>c";
            group = "code";
          }
          {
            __unkeyed-1 = "<leader>d";
            group = "diagnostics";
          }
          {
            __unkeyed-1 = "<leader>f";
            group = "find";
          }
          {
            __unkeyed-1 = "<leader>g";
            group = "git";
          }
          {
            __unkeyed-1 = "<leader>u";
            group = "ui";
          }
          {
            __unkeyed-1 = "<leader>w";
            group = "windows";
            proxy = "<C-w>";
          }
        ];
      };
    };

    nvim-autopairs.enable = true;
    nvim-surround.enable = true;
    todo-comments.enable = true;

    bufferline = {
      enable = true;
      settings.options.always_show_bufferline = false;
    };

    oil = {
      enable = true;
      settings = {
        delete_to_trash = true;
        watch_for_changes = true;
        view_options.show_hidden = true;
        keymaps = {
          # Keep <C-h>/<C-l> for window navigation (smart-splits) inside Oil.
          "<C-h>" = false;
          "<C-l>" = false;
          "<C-r>" = "actions.refresh";
        };
      };
    };

    snacks = {
      enable = true;
      settings = {
        notifier.enabled = true;
        indent.enabled = true;
        words.enabled = true;
        bigfile.enabled = true;
        quickfile.enabled = true;
        dashboard = {
          enabled = true;
          preset = {
            header = ''
              ▄▄▄    ▄▄▄  ▄▄▄▄▄▄▄   ▄▄▄▄▄   ▄▄▄▄  ▄▄▄▄ ▄▄▄▄▄ ▄▄▄      ▄▄▄
              ████▄  ███ ███▀▀▀▀▀ ▄███████▄ ▀███  ███▀  ███  ████▄  ▄████
              ███▀██▄███ ███▄▄    ███   ███  ███  ███   ███  ███▀████▀███
              ███  ▀████ ███      ███▄▄▄███  ███▄▄███   ███  ███  ▀▀  ███
              ███    ███ ▀███████  ▀█████▀    ▀████▀   ▄███▄ ███      ███
            '';
            keys = [
              {
                icon = " ";
                key = "f";
                desc = "Find files";
                action = ":Telescope find_files";
              }
              {
                icon = " ";
                key = "n";
                desc = "New file";
                action = ":ene | startinsert";
              }
              {
                icon = " ";
                key = "g";
                desc = "Search in files";
                action = ":Telescope live_grep";
              }
              {
                icon = " ";
                key = "r";
                desc = "Recent files";
                action = ":Telescope oldfiles";
              }
              {
                icon = " ";
                key = "c";
                desc = "Nix config";
                action = ":Telescope find_files cwd=~/Projects/nix-config";
              }
              {
                icon = " ";
                key = "q";
                desc = "Quit";
                action = ":qa";
              }
            ];
          };
          sections = [
            { section = "header"; }
            {
              section = "keys";
              gap = 1;
              padding = 1;
            }
            {
              section = "recent_files";
              limit = 8;
            }
          ];
        };
      };
    };
  };

  dependencies.ripgrep = {
    enable = true;
    packageFallback = true;
  };
}
