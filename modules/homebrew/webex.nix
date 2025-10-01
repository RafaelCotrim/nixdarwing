{ pkgs, lib, config, ... }:
{
  options = {
    webexHomebrew.enable = lib.mkEnableOption "enables Webex";
  };

  config =  lib.mkIf config.webexHomebrew.enable {
    homebrew.casks = [
        "webex"
    ];
  };
}