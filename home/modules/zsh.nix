{ config, pkgs, inputs, ... }:

{
  programs.zsh = {
    enable = true;

    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    history = {
      size = 10000;
      save = 10000;
      share = true;
      ignoreDups = true;
      ignoreSpace = true;
    };

    shellAliases = {
      ll = "ls -lah";
      gs = "git status";
      ga = "git add";
      gc = "git commit";
      gp = "git push";
      gl = "git log --oneline --graph --decorate";
      onix-rebuild = "sudo nixos-rebuild switch --flake /home/attar/nixos-dotfiles/flake.nix";
      onix-dry = "sudo nixos-rebuild dry-build --flake /home/attar/nixos-dotfiles/flake.nix";
    };
    oh-my-zsh = {
      enable = true;

      plugins = [
        "git"
        "sudo"
        "history"
        "command-not-found"
      ];
    };
  };

  programs.starship.enable = false;
}



