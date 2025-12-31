{ config, pkgs, inputs, ... }:

{
  programs.git = {
    enable = true;
    settings.user = {
      name = "Asli";
      email = "work.atrvoid@gmail.com";
    };
    settings.init.defaultBranch = "main";
  };
}
