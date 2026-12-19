{ lib, ... }:
let
  bind = mode: key: action: desc: {
    inherit mode key action;
    options.desc = desc;
  };

  # Run a Lua snippet, wrapped in a function so it is evaluated lazily.
  lua = code: { __raw = "function() ${code} end"; };

  directions = [
    {
      key = "h";
      name = "left";
    }
    {
      key = "j";
      name = "down";
    }
    {
      key = "k";
      name = "up";
    }
    {
      key = "l";
      name = "right";
    }
  ];

  # <C-hjkl> moves between windows, <A-hjkl> resizes.
  # From a terminal buffer the move first leaves terminal mode.
  windowKeys = lib.concatMap (d: [
    (bind "n" "<C-${d.key}>" (lua "require('smart-splits').move_cursor_${d.name}()")
      "Go to ${d.name} window"
    )
    (bind "t" "<C-${d.key}>" "<C-\\><C-n><cmd>lua require('smart-splits').move_cursor_${d.name}()<CR>"
      "Go to ${d.name} window"
    )
    (bind "n" "<A-${d.key}>" (lua "require('smart-splits').resize_${d.name}()")
      "Resize window ${d.name}"
    )
  ]) directions;
in
{
  keymaps = [
    # Editing
    (bind "i" "jk" "<Esc>" "Exit insert mode")
    (bind "n" "<Esc>" "<cmd>nohlsearch<CR>" "Clear search highlight")
    (bind "x" "<" "<gv" "Indent left, keep selection")
    (bind "x" ">" ">gv" "Indent right, keep selection")
    (bind "n" "<C-d>" "<C-d>zz" "Half-page down, centered")
    (bind "n" "<C-u>" "<C-u>zz" "Half-page up, centered")

    # Buffers
    (bind "n" "<S-h>" "<cmd>bprevious<CR>" "Previous buffer")
    (bind "n" "<S-l>" "<cmd>bnext<CR>" "Next buffer")
    (bind "n" "<leader>bd" (lua "Snacks.bufdelete()") "Close buffer")

    # Files and search
    (bind "n" "<leader>o" "<cmd>Oil<CR>" "File explorer")
    (bind "n" "<leader>ff" "<cmd>Telescope find_files<CR>" "Find files")
    (bind "n" "<leader>fg" "<cmd>Telescope live_grep<CR>" "Search in files")
    (bind "n" "<leader>fb" "<cmd>Telescope buffers<CR>" "Find buffers")
    (bind "n" "<leader>fr" "<cmd>Telescope oldfiles<CR>" "Recent files")
    (bind "n" "<leader>fh" "<cmd>Telescope help_tags<CR>" "Help tags")
    (bind [ "n" "x" "o" ] "s" (lua "require('flash').jump()") "Flash jump")

    # Code
    (bind [
      "n"
      "x"
    ] "<leader>cf" (lua "require('conform').format({ async = true })") "Format buffer or selection")

    # Git
    (bind "n" "]h" (lua "require('gitsigns').nav_hunk('next')") "Next hunk")
    (bind "n" "[h" (lua "require('gitsigns').nav_hunk('prev')") "Previous hunk")
    (bind "n" "<leader>gs" "<cmd>Gitsigns stage_hunk<CR>" "Stage or unstage hunk")
    (bind "n" "<leader>gr" "<cmd>Gitsigns reset_hunk<CR>" "Reset hunk")
    (bind "n" "<leader>gp" "<cmd>Gitsigns preview_hunk<CR>" "Preview hunk")
    (bind "n" "<leader>gb" "<cmd>Gitsigns blame_line<CR>" "Blame line")

    # Diagnostics
    (bind "n" "<leader>dd" (lua "vim.diagnostic.open_float()") "Diagnostic at cursor")
    (bind "n" "<leader>dq" (lua "vim.diagnostic.setloclist()") "Buffer diagnostics")
    (bind "n" "<leader>dQ" (lua "vim.diagnostic.setqflist()") "All diagnostics")

    # UI
    (bind "n" "<leader>us" "<cmd>setlocal spell!<CR>" "Toggle spell checking")
    (bind "n" "<leader>uh" (lua "vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())")
      "Toggle inlay hints"
    )
    (bind "n" "<leader>ul" (lua "vim.lsp.codelens.enable(not vim.lsp.codelens.is_enabled())")
      "Toggle code lenses"
    )
    (bind "n" "<leader>uf" (lua "vim.g.disable_autoformat = not vim.g.disable_autoformat")
      "Toggle format on save"
    )
    (bind "n" "<leader>nh" (lua "Snacks.notifier.show_history()") "Notification history")
    (bind "n" "<leader>?" (lua "require('which-key').show({ global = false })") "Buffer keymaps")
    (bind "n" "]]" (lua "Snacks.words.jump(vim.v.count1)") "Next reference")
    (bind "n" "[[" (lua "Snacks.words.jump(-vim.v.count1)") "Previous reference")

    # Tabs
    (bind "n" "<leader><Tab>n" "<cmd>tabnew<CR>" "New tab")
    (bind "n" "<leader><Tab>d" "<cmd>tabclose<CR>" "Close tab")

    # Terminal
    (bind "n" "<leader>tt" (lua "Snacks.terminal.toggle()") "Toggle terminal")
    (bind [ "n" "t" ] "<C-\\>" (lua "Snacks.terminal.toggle()") "Toggle terminal")
    (bind "t" "<Esc><Esc>" "<C-\\><C-n>" "Exit terminal mode")
  ]
  ++ windowKeys;

  # Buffer-local; set when a language server attaches.
  lsp.keymaps = [
    {
      key = "gd";
      mode = "n";
      lspBufAction = "definition";
      options.desc = "Go to definition";
    }
    {
      key = "<leader>ca";
      mode = [
        "n"
        "x"
      ];
      lspBufAction = "code_action";
      options.desc = "Code action";
    }
    {
      key = "<leader>cr";
      mode = "n";
      lspBufAction = "rename";
      options.desc = "Rename symbol";
    }
  ];
}
