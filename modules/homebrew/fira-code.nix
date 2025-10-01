{ pkgs, lib, config, ... }:
{
  options = {
    firaCodeHomebrew.enable = lib.mkEnableOption "enables FiraCode";
  };

  config =  lib.mkIf config.webexHomebrew.enable {
    homebrew.casks = [
        "font-fira-code"
    ];
  };
}