{ config, pkgs, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = false;
    initContent = ''
      [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

      zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
      zstyle ':completion:*' list-colors "$\{(s.:.)LS_COLURS}"
      zstyle ':completion:*' use-cache on
      zstyle ':completion:*' cache-path ~/.zcompdump
      zstyle ':completion:*' menu no
      zstyle ':fzf-tab:completion:cd:*' fzf-preview 'ls --color $realpath'
      zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'

      compinit -C

      bindkey '^f' autosuggest-accept
      bindkey '^p' history-search-backward
      bindkey '^n' history-search-forward
      bindkey '^[[1;5A' history-substring-search-up
      bindkey '^[[1;5B' history-substring-search-down

      eval "$(fzf --zsh)"
      eval "$(zoxide init --cmd cd zsh)"
    '';

    zplug = {
      enable = true;
      plugins = [
        { name = "romkatv/powerlevel10k"; tags = [ "as:theme" "defer:1" ]; }

        { name = "zsh-users/zsh-autosuggestions"; tags = [ "defer:1" ]; }
        { name = "zsh-users/zsh-syntax-highlighting"; tags = [ "defer:1" ]; }
        { name = "zsh-users/zsh-completions"; tags = [ "defer:1" ]; }
        { name = "Aloxaf/fzf-tab"; tags = [ "defer:2" ]; }
        { name = "plugins/sudo"; tags = [ "from:oh-my-zsh" "defer:2" ]; }
        { name = "plugins/copyfile"; tags = [ "from:oh-my-zsh" "defer:2" ]; }
        { name = "plugins/copydir"; tags = [ "from:oh-my-zsh" "defer:2" ]; }
        { name = "plugins/history-substring-search"; tags = [ "from:oh-my-zsh" "defer:2" ]; }
      ];
    };

    shellAliases = {
      ll = "ls -la";
      onix-update = "sudo nixos-rebuild switch --flake /home/attar/nixos-dotfiles";
      onix-garbage = "sudo nix-collect-garbage -d";
    };



    history = {
      size = 10000;
      ignoreAllDups = true;
      ignoreDups = true;
      saveNoDups = true;
      ignoreSpace = true;
      findNoDups = true;
      share = true;
      append = true;
    };
  };
}

