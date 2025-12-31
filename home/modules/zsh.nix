{ config, pkgs, inputs, ... }:

{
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
}


