{ pkgs, lib, config, ... }:
{
  options = {
    dockerHomebrew.enable = lib.mkEnableOption "enables Docker";
  };

  config =  lib.mkIf config.dockerHomebrew.enable {
    homebrew.casks = [
        "docker"
    ];
  };
}