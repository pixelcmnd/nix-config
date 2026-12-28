{lib, ...}: let
  bind = mode: key: action: desc: {
    inherit mode key action;
    options.desc = desc;
  };

  # Run a Lua snippet, wrapped in a function so it is evaluated lazily.
  lua = code: {__raw = "function() ${code} end";};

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
  windowKeys =
    lib.concatMap (d: [
      (
        bind "n" "<C-${d.key}>" (lua "require('smart-splits').move_cursor_${d.name}()")
        "Go to ${d.name} window"
      )
      (
        bind "t" "<C-${d.key}>" "<C-\\><C-n><cmd>lua require('smart-splits').move_cursor_${d.name}()<CR>"
        "Go to ${d.name} window"
      )
      (
        bind "n" "<A-${d.key}>" (lua "require('smart-splits').resize_${d.name}()")
        "Resize window ${d.name}"
      )
    ])
    directions;
in {
  keymaps =
    [
      # Editing
      (bind "i" "jk" "<Esc>" "Exit insert mode")
      (bind "n" "<Esc>" "<cmd>nohlsearch<CR>" "Clear search highlight")
      # Not in insert mode: <C-s> there is Neovim's LSP signature help.
      (bind ["n" "x"] "<C-s>" "<cmd>write<CR><Esc>" "Save file")
      (bind "x" "<" "<gv" "Indent left, keep selection")
      (bind "x" ">" ">gv" "Indent right, keep selection")
      (bind "x" "<Tab>" ">gv" "Indent right, keep selection")
      (bind "x" "<S-Tab>" "<gv" "Indent left, keep selection")
      (bind "n" "<C-d>" "<C-d>zz" "Half-page down, centered")
      (bind "n" "<C-u>" "<C-u>zz" "Half-page up, centered")

      # Buffers (<S-h>/<S-l> cycle; [b and ]b are Neovim defaults for the same)
      (bind "n" "<S-h>" "<cmd>bprevious<CR>" "Previous buffer")
      (bind "n" "<S-l>" "<cmd>bnext<CR>" "Next buffer")
      (bind "n" "<leader>bb" "<cmd>buffer #<CR>" "Alternate buffer")
      (bind "n" "<leader>bd" (lua "Snacks.bufdelete()") "Close buffer")
      (bind "n" "<leader>bo" (lua "Snacks.bufdelete.other()") "Close other buffers")
      (bind "n" "<leader>bh" "<cmd>BufferLineCloseLeft<CR>" "Close buffers to the left")
      (bind "n" "<leader>bl" "<cmd>BufferLineCloseRight<CR>" "Close buffers to the right")
      (bind "n" "<leader>bp" "<cmd>BufferLinePick<CR>" "Pick buffer")
      (bind "n" "<leader>bP" "<cmd>BufferLineTogglePin<CR>" "Pin or unpin buffer")
      (bind "n" "<leader>b<" "<cmd>BufferLineMovePrev<CR>" "Move buffer left")
      (bind "n" "<leader>b>" "<cmd>BufferLineMoveNext<CR>" "Move buffer right")

      # Tabs (tab pages). Builtin: gt / gT next / previous, {N}gt go to tab N.
      (bind "n" "<leader><Tab><Tab>" "<cmd>tabnew<CR>" "New tab")
      (bind "n" "<leader><Tab>s" "<cmd>tab split<CR>" "Current buffer in new tab")
      (bind "n" "<leader><Tab>d" "<cmd>tabclose<CR>" "Close tab")
      (bind "n" "<leader><Tab>o" "<cmd>tabonly<CR>" "Close other tabs")
      (bind "n" "<leader><Tab>]" "<cmd>tabnext<CR>" "Next tab")
      (bind "n" "<leader><Tab>[" "<cmd>tabprevious<CR>" "Previous tab")
      (bind "n" "<leader><Tab>f" "<cmd>tabfirst<CR>" "First tab")
      (bind "n" "<leader><Tab>l" "<cmd>tablast<CR>" "Last tab")
      (bind "n" "<leader><Tab>>" "<cmd>tabmove +1<CR>" "Move tab right")
      (bind "n" "<leader><Tab><" "<cmd>tabmove -1<CR>" "Move tab left")

      # Windows. <leader>w is a proxy for <C-w> (<leader>ws split, wv vsplit,
      # wc close, wo only, w= equalize, wT move window to its own tab, ...).
      (bind "n" "<leader>wm" (lua "Snacks.zen.zoom()") "Maximize window (toggle)")

      # Files and search
      (bind "n" "<leader>o" "<cmd>Oil<CR>" "File explorer (current directory)")
      (bind "n" "<leader>O" "<cmd>Oil --float<CR>" "File explorer (floating)")
      (bind "n" "-" "<cmd>Oil<CR>" "File explorer (parent of current file)")
      (bind "n" "<leader>fn" "<cmd>enew<CR>" "New empty buffer")
      (bind "n" "<leader>ff" "<cmd>Telescope find_files<CR>" "Find files")
      (bind "n" "<leader>fg" "<cmd>Telescope live_grep<CR>" "Search in files")
      (bind ["n" "x"] "<leader>fw" "<cmd>Telescope grep_string<CR>" "Search word or selection")
      (bind "n" "<leader>fb" "<cmd>Telescope buffers<CR>" "Find buffers")
      (bind "n" "<leader>fr" "<cmd>Telescope oldfiles<CR>" "Recent files")
      (bind "n" "<leader>fs" "<cmd>Telescope lsp_document_symbols<CR>" "Symbols in buffer")
      (bind "n" "<leader>fh" "<cmd>Telescope help_tags<CR>" "Help tags")
      (bind "n" "<leader>fk" "<cmd>Telescope keymaps<CR>" "Find keymaps")
      (bind "n" "<leader>fc" "<cmd>Telescope commands<CR>" "Find commands")
      (bind "n" "<leader>/" "<cmd>Telescope current_buffer_fuzzy_find<CR>" "Search in buffer")
      (bind ["n" "x" "o"] "s" (lua "require('flash').jump()") "Flash jump")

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
      (
        bind "n" "<leader>uh" (lua "vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())")
        "Toggle inlay hints"
      )
      (
        bind "n" "<leader>ul" (lua "vim.lsp.codelens.enable(not vim.lsp.codelens.is_enabled())")
        "Toggle code lenses"
      )
      (
        bind "n" "<leader>uf" (lua "vim.g.disable_autoformat = not vim.g.disable_autoformat")
        "Toggle format on save"
      )
      (bind "n" "<leader>nh" (lua "Snacks.notifier.show_history()") "Notification history")
      (bind "n" "<leader>?" (lua "require('which-key').show({ global = false })") "Buffer keymaps")
      (bind "n" "]]" (lua "Snacks.words.jump(vim.v.count1)") "Next reference")
      (bind "n" "[[" (lua "Snacks.words.jump(-vim.v.count1)") "Previous reference")

      # Quit
      (bind "n" "<leader>qq" "<cmd>qa<CR>" "Quit all")

      # Terminal
      (bind "n" "<leader>tt" (lua "Snacks.terminal.toggle()") "Toggle terminal")
      (bind ["n" "t"] "<C-\\>" (lua "Snacks.terminal.toggle()") "Toggle terminal")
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
