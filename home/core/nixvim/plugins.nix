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
            __unkeyed-1 = "<leader><Tab>";
            group = "tabs";
          }
          {
            __unkeyed-1 = "<leader>b";
            group = "buffers";
          }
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
            group = "file/find";
          }
          {
            __unkeyed-1 = "<leader>g";
            group = "git";
          }
          {
            __unkeyed-1 = "<leader>q";
            group = "quit";
          }
          {
            __unkeyed-1 = "<leader>t";
            group = "terminal";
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

    # Shows buffers on the left and, with more than one tab page, a tab
    # indicator on the right. Always visible: with "false" it would hide
    # whenever only one buffer is open, which also hides the tab pages.
    bufferline = {
      enable = true;
      settings.options.always_show_bufferline = true;
    };

    # Oil edits the filesystem like a buffer:
    #   o / O          new line = new file (end the name with / for a directory)
    #   dd, cw, p      delete, rename, move/copy (cut and paste lines)
    #   :w or <C-s>    apply the changes (asks for confirmation)
    oil = {
      enable = true;
      settings = {
        delete_to_trash = true;
        watch_for_changes = true;
        skip_confirm_for_simple_edits = true; # no prompt for a single create/rename; deletes still ask
        view_options.show_hidden = true;
        keymaps = {
          # <C-h>/<C-l> stay window navigation (smart-splits) and <C-s> stays
          # "save" everywhere. Splits use the same keys as Telescope instead.
          "<C-h>" = false;
          "<C-l>" = false;
          "<C-s>" = false;
          "<C-v>" = {
            __unkeyed-1 = "actions.select";
            opts.vertical = true;
            desc = "Open in vertical split";
          };
          "<C-x>" = {
            __unkeyed-1 = "actions.select";
            opts.horizontal = true;
            desc = "Open in horizontal split";
          };
          "<C-t>" = {
            __unkeyed-1 = "actions.select";
            opts.tab = true;
            desc = "Open in new tab";
          };
          "gr" = "actions.refresh"; # <C-r> stays redo
          "gy" = "actions.copy_entry_path";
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
                action = ":Telescope find_files cwd=~/Projects/nix/nix-config";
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
            {section = "header";}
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
