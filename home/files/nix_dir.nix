{ pkgs, lib, ... }:

{

 home.activation.cloneNixosConfig = lib.hm.dag.entryAfter ["writeBoundary"] ''
   if [ ! -d $HOME/nixos_config ]; then
     ${pkgs.git}/bin/git clone https://github.com/jmariano-cern/nixos_config $HOME/nixos_config
   fi
 '';
  
}
