{ config, pkgs, inputs, ... }:

{
  imports = [
    inputs.nixvim.homeModules.nixvim
  ];

  programs.nixvim = {
    enable = true;
    globals = {
      mapleader = " ";
      maplocalleader = " ";
    };

    opts = {
      number = true;
      relativenumber = true;
      tabstop = 2;
      shiftwidth = 2;
      expandtab = true;
      smartindent = true;
      clipboard = "unnamedplus";
    };


    keymaps = [
      {
        mode = "n";
        key = "<c-u>";
        action = "<c-u>zz";
        options = { noremap = true; silent = true; };
      }
      #      {
      #        mode = "v";
      #        key = "p";
      #        action.__raw = ''
      #          function()
      #            local old_clipboard = vim.opt.clipboard
      #            vim.opt.clipboard = ""
      #
      #            vim.cmd('normal! "_dP')
      #
      #            vim.opt.clipboard = old_clipboard
      #          end
      #        '';
      #        options = { noremap = true; silent = true; };
      #      }
      {
        mode = "n";
        key = "<c-d>";
        action = "<c-d>zz";
        options = { noremap = true; silent = true; };
      }
      {
        mode = "n";
        key = "n";
        action = "nzz";
        options = { noremap = true; silent = true; };
      }
      {
        mode = "n";
        key = "n";
        action = "nzz";
        options = { noremap = true; silent = true; };
      }
    ];

    plugins = {


      auto-save = {
        enable = true;
        settings = {
          debounce_delay = 1000;
        };
      };

      treesitter = {
        enable = true;
        settings = {
          #highlight.enable = true;
          indent.enable = true;
          ensureinstalled = [
            "python"
            "nix"
            "javascript"
            "typescript"
            "html"
            "css"
            "json"
            "toml"
            "bash"
            "regex"
          ];
        };
      };

      cmp = {
        enable = true;
        settings = {
          sources = [
            { name = "nvim_lsp"; }
            { name = "buffer"; }
            { name = "path"; }
          ];
        };
      };

      lsp = {
        enable = true;
        servers = {
          pyright.enable = true;
          nil_ls.enable = true;
          ts_ls.enable = true;
          html.enable = true;
          cssls.enable = true;
          jsonls.enable = true;
          bashls.enable = true;
        };
      };

      lualine.enable = true;
      which-key.enable = true;
      gitsigns.enable = true;
      telescope.enable = true;
      web-devicons.enable = true;

      conform-nvim = {
        enable = true;
        settings = {
          format_on_save = {
            timeout_ms = 500;
            lsp_fallback = true;
          };
          formatters_by_ft = {
            python = [ "black" ];
            nix = [ "nixpkgs_fmt" ];
            javascript = [ "prettier" ];
            typescript = [ "prettier" ];
            html = [ "prettier" ];
            css = [ "prettier" ];
            json = [ "prettier" ];
          };
        };
      };
    };
  };

}


