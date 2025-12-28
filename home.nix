{ config, pkgs, inputs,...}:

{
  imports = [
    inputs.zen-browser.homeModules.twilight
    inputs.nixvim.homeManagerModules.nixvim
  ]; 

  home = {
    username = "attar";
    homeDirectory = "/home/attar";
    stateVersion = "25.11";
    packages = with pkgs; [
  wireguard-tools
];    
  };


 programs.zsh = {
  enable = true;
  enableCompletion = true;
  autosuggestion.enable = true;
  syntaxHighlighting.enable = true;

  oh-my-zsh = {
    enable = true;
    theme = "robbyrussell";
    plugins = [
      "git"
      "z"
    ];
     };

  shellAliases = {
    ll = "ls -la";
    "onix-update" = "sudo nixos-rebuild switch --flake /home/attar/nixos-dotfiles"; 
  };
};

programs.nixvim.enable = true;
  programs.zen-browser = {
    enable = true;
  };
 
  programs.git = {
    enable = true;
    settings = {
      user = {
        name  = "Asli";
        email = "work.atrvoid@gmail.com";
      };
      init.defaultBranch = "main";
    };
  };

  home.file.".config/btop".source = ./config/btop;

}
