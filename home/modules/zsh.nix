{ config, pkgs, inputs, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    dotDir = "${config.home.homeDirectory}/modules";
    initContent = ''
      source ~/.p10k.zsh

      bindkey 'esc' autosuggestion-accept
    '';

    zplug = {
      enable = true;
      plugins = [
        { name = " zsh-users/zsh-autosuggestions "; }
        { name = " romkatv/powerlevel10k "; tags = [ as:theme depth:1 ]; }
      ];
    };

    shellAliases = {
      ll = "
      ls - la ";
      onix-update = "
      sudo
      nixos-rebuild
      switch - -flake /home/attar/nixos-dotfiles ";
      onix-garbage = "
      sudo
      nix-collect-garbage - d ";
    };

    history.size = 10000;
    history.ignoreAllDups = true;
  };
}





