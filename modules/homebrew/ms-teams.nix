{ pkgs, lib, config, ... }:
{
  options = {
    microsoftTeamsHomebrew.enable = lib.mkEnableOption "enables Microsoft Teams";
  };

  config =  lib.mkIf config.microsoftTeamsHomebrew.enable {
    homebrew.casks = [
        "microsoft-teams"
    ];
  };
}