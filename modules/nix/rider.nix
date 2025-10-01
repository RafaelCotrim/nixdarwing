{ pkgs, lib, config, ... }: 
{
  options = {
    rider.enable = lib.mkEnableOption "enables Rider";
  };

  config =  lib.mkIf config.rider.enable {
    environment.systemPackages = [ 
        pkgs.jetbrains.rider
    ];
  };
}