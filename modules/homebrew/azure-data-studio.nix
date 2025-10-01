{ pkgs, lib, config, ... }:
{
  options = {
    azureDataStudioHomebrew.enable = lib.mkEnableOption "enables Azure Data Studio";
  };

  config =  lib.mkIf config.azureDataStudioHomebrew.enable {
    homebrew.casks = [
        "azure-data-studio"
    ];
  };
}