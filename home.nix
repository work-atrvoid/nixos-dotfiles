{ config, pkgs, inputs, ... }:

{
  imports = [
    inputs.zen-browser.homeModules.twilight
    inputs.nixvim.homeModules.nixvim
  ];

  home = {
    username = "attar";
    homeDirectory = "/home/attar";
    stateVersion = "25.11";
    sessionVariables = { NIXOS_OZONE_WL = "1"; };


    packages = with pkgs; [
      wireguard-tools
      black
      nixpkgs-fmt
      nodePackages.prettier
      nodejs
      tree-sitter
      ripgrep
      swww
      wallust
      waypaper
      matugen
    ];
  };

  # TODO xdg.mimeApps.defaultApplications = {}; -> default apps for each different kind of file.
  xdg = {
    portal = {
      enable = true;
      extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
      config.common.default = "*";
    };
  };
   
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    oh-my-zsh = {
      enable = true;
      theme = "robbyrussell";
      plugins = [ "git" "z" ];
    };

    shellAliases = {
      ll = "ls -la";
      onix-update = "sudo nixos-rebuild switch --flake /home/attar/nixos-dotfiles";
      onix-garbage = "sudo nix-collect-garbage -d";
    };
  };

  programs.nixvim = {
    enable = true;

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
        key = "<C-u>";
        action = "<C-u>zz";
        options = { noremap = true; silent = true; };
      }
      {
        mode = "n";
        key = "<C-d>";
        action = "<C-d>zz";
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
        key = "N";
        action = "Nzz";
        options = { noremap = true; silent = true; };
      }
    ];

    plugins = {

      auto-save = {
        enable = true;
        settings = {
          debounce_delay = 1000;
          execution_message = {
            message = "💾 AutoSaved";
            dim = 0.18;
            cleaning_interval = 1250;
          };
        };
      };

      treesitter = {
        enable = true;
        settings = {
          highlight.enable = true;
          indent.enable = true;
          ensureInstalled = [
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
            timeout_ms = 0;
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

  programs.zen-browser.enable = true;

  programs.git = {
    enable = true;
    settings.user = {
      name = "Asli";
      email = "work.atrvoid@gmail.com";
    };
    settings.init.defaultBranch = "main";
  };

  home.file.".config/btop".source = ./config/btop;
}


