{ pkgs, lib, config, ... }: 
{
  options = {
    todoistHomebrew.enable = lib.mkEnableOption "enables Todoist";
  };

  config = lib.mkIf config.todoistHomebrew.enable {
    homebrew.casks = [
        "todoist-app"
    ];
  };
}