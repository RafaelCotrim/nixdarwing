{ pkgs, lib, config, ... }: 
{
  options = {
    datagrip.enable = lib.mkEnableOption "enables Data Grip";
  };

  config =  lib.mkIf config.datagrip.enable {
    environment.systemPackages = [ 
        pkgs.jetbrains.datagrip
    ];
  };
}