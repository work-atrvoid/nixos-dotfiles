{ config, pkgs, inputs, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = false;
    syntaxHighlighting.enable = false;
    #dotDir = "${config.home.homeDirectory}/modules";
    initContent = ''
      bindkey 'esc' autosuggestion-accept
    '';

    plugins = [
      {
        name = "powerlevel10k";
        src = pkgs.zsh-powerlevel10k;
        file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
      }
      {
        name = "powerlevel10k-config";
        src = ./zsh;
        file = "p10k.zsh";
      }
    ];

    shellAliases = {
      ll = "ls -la";
      onix-update = "sudo nixos-rebuild switch --flake /home/attar/nixos-dotfiles";
      onix-garbage = "sudo nix-collect-garbage -d";
    };

    history.size = 10000;
    history.ignoreAllDups = true;
  };
}





