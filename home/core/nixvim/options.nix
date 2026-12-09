{
  colorschemes.gruvbox.enable = true;

  globals = {
    mapleader = " ";
    maplocalleader = "\\";
  };

  opts = {
    number = true;
    relativenumber = true;
    cursorline = true;
    signcolumn = "yes";
    scrolloff = 8;
    termguicolors = true;
    showmode = false;
    winborder = "rounded";
    list = true;
    listchars = {
      tab = "» ";
      trail = "·";
      nbsp = "␣";
    };

    # Behaviour
    mouse = "a";
    clipboard = "unnamedplus";
    undofile = true;
    confirm = true;
    updatetime = 250;
    splitright = true;
    splitbelow = true;
    breakindent = true;
    inccommand = "split";
    ignorecase = true;
    smartcase = true;
    expandtab = true;
    shiftwidth = 2;
    tabstop = 2;
    foldlevelstart = 99;

    spelllang = [
      "en"
      "ru"
      "es"
    ];
    spellfile = "~/.local/share/nvim/site/spell/custom.utf-8.add";
  };

  diagnostic.settings = {
    virtual_text = true;
    severity_sort = true;
    jump.float = true;
  };

  autoCmd = [
    {
      event = "TextYankPost";
      callback.__raw = "function() vim.hl.on_yank() end";
      desc = "Highlight yanked text";
    }
    {
      event = "BufReadPost";
      callback.__raw = ''
        function(args)
          local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
          if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(args.buf) then
            pcall(vim.api.nvim_win_set_cursor, 0, mark)
          end
        end
      '';
      desc = "Restore last cursor position";
    }
    {
      event = [
        "FocusGained"
        "TermClose"
        "TermLeave"
      ];
      command = "checktime";
      desc = "Reload files changed outside Neovim";
    }
    {
      event = "VimResized";
      command = "tabdo wincmd =";
      desc = "Keep splits equal after resizing";
    }
    {
      event = "FileType";
      pattern = [
        "markdown"
        "text"
        "gitcommit"
      ];
      command = "setlocal spell";
      desc = "Spell-check prose";
    }
  ];
}
