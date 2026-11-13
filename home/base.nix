# home/youruser.nix

{ config, pkgs, lib, ... }:

{
  home = {
    # username      = "youruser";
    # homeDirectory = "/home/youruser";
    stateVersion  = "25.11";
    #packages = with pkgs; [ gh lazygit direnv ];
  };

  imports = [
    ./programs/alacritty.nix
    ./programs/bash.nix
    ./programs/git.nix
    ./programs/emacs.nix
    ./programs/gpg-agent.nix
    ./programs/btop.nix
    #./programs/firefox.nix
    ./files/bin_dir.nix
    ./files/wallpapers_dir.nix
    #./files/upm_backup.nix
    #./files/nix_dir.nix
  ];
  
 # programs.direnv = {
 #   enable            = true;
 #   nix-direnv.enable = true;
 # };

}
