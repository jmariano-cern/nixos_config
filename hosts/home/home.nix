# hosts/editing/default.nix
#
# Editing/production machine — video editing packages + Nvidia drivers.
# Build with: sudo nixos-rebuild switch --flake .#editing
#
{ config, pkgs, lib, groups, ... }:

{
  networking.hostName = "home";

  myUsers = [
    "begonia"
    # "youruser"
    # "testuser"
  ];
  
  imports = [
    ../../modules/nvidia.nix   # Pull in Nvidia drivers for this host only
    ../../modules/home-manager.nix
  ];

  environment.systemPackages =
    groups.x11
    ++ groups.web
    ++ groups.media
    ++ groups.photo
    ++ groups.editing
    ++ groups.audio
    ++ groups.programming
    ++ groups.latex
    ++ groups.printing_3d
    ++ groups.modelling_3d
    ++ groups.colorcal
    ++ groups.virtualization
    # Add individual packages specific to this machine below:
    ++ (with pkgs; [
      # blender
    ]);

  virtualisation.libvirtd = {
    enable = true;
    qemu.package = pkgs.qemu_kvm;
    qemu.vhostUserPackages = [ pkgs.virtiofsd ];
  };
  
  # Large /tmp on tmpfs is useful for video scratch space
  # boot.tmp = {
  #   useTmpfs   = true;
  #   tmpfsSize  = "16G";
  # };

  # DO NOT CHANGE
  system.stateVersion = "25.05";
}
