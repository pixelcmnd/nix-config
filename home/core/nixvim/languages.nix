{
  config,
  lib,
  ...
}: let
  jsLike = [
    "javascript"
    "javascriptreact"
    "typescript"
    "typescriptreact"
  ];

  prettierFiletypes =
    jsLike
    ++ [
      "html"
      "css"
      "scss"
      "less"
      "vue"
      "graphql"
      "json"
      "jsonc"
      "yaml"
      "markdown"
    ];
in {
  plugins = {
    treesitter = {
      enable = true;
      highlight.enable = true;
      indent.enable = true;
      folding.enable = true;
      grammarPackages = with config.plugins.treesitter.package.builtGrammars; [
        bash
        c
        cmake
        cpp
        css
        diff
        gitcommit
        go
        html
        java
        javascript
        json
        just
        lua
        make
        markdown
        markdown_inline
        nix
        proto
        python
        regex
        rust
        slint
        toml
        tsx
        typescript
        vim
        vimdoc
        yaml
      ];
    };

    # Completion. Registers its own LSP capabilities.
    blink-cmp = {
      enable = true;
      settings = {
        keymap.preset = "enter"; # <CR> accepts, <C-n>/<C-p> select, <C-e> closes
        completion.list.selection.preselect = false; # <CR> only accepts an item you picked
      };
    };

    lspconfig.enable = true;

    # Formatting: `:Fmt` or <leader>cf. Filetypes without a formatter below
    # (python, toml, java, ...) fall back to their language server.
    conform-nvim = {
      enable = true;
      settings = {
        formatters_by_ft =
          lib.genAttrs prettierFiletypes (_: ["prettier"])
          // {
            nix = ["alejandra"];
            rust = ["rustfmt"];
            c = ["clang-format"];
            cpp = ["clang-format"];
            sh = ["shfmt"];
            bash = ["shfmt"];
          };

        format_on_save.__raw = ''
          function(bufnr)
            if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
              return
            end
            return { timeout_ms = 1000, lsp_format = "fallback" }
          end
        '';

        formatters = {
          rustfmt.options.default_edition = "2024";
          shfmt.prepend_args = [
            "-ci"
            "-sr"
          ];
        };
      };
    };

    # Linting on save. Python, C/C++ and Rust diagnostics come from ruff,
    # clangd and rust-analyzer (clippy) instead.
    lint = {
      enable = true;
      lintersByFt =
        lib.genAttrs jsLike (_: ["biomejs"])
        // {
          nix = [
            "statix"
            "deadnix"
          ];
          sh = ["shellcheck"];
          bash = ["shellcheck"];
        };
      autoCmd.callback.__raw = ''
        function()
          if vim.bo.buftype ~= "" then return end
          require("lint").try_lint()
          require("lint").try_lint("codespell")
        end
      '';
    };
  };

  lsp = {
    inlayHints.enable = true;
    codelens.enable = true;
    linkedEditingRange.enable = true;

    servers = {
      clangd.enable = true;
      jdtls.enable = true;
      markdown_oxide.enable = true;
      pyright.enable = true;
      ruff.enable = true;
      slint_lsp.enable = true;
      taplo.enable = true;
      ts_ls.enable = true;

      rust_analyzer = {
        enable = true;
        config.settings.rust-analyzer.check.command = "clippy";
      };

      nixd = {
        enable = true;
        config.settings.nixd.formatting.command = ["alejandra"];
      };
    };
  };

  userCommands = {
    Fmt = {
      command.__raw = "function() require('conform').format({ async = true }) end";
      desc = "Format current buffer";
    };

    W = {
      command.__raw = ''
        function()
          vim.b.disable_autoformat = true
          local ok, err = pcall(vim.cmd.write)
          vim.b.disable_autoformat = nil
          if not ok then
            vim.notify(err, vim.log.levels.ERROR)
          end
        end
      '';
      desc = "Save without formatting";
    };
  };
}
