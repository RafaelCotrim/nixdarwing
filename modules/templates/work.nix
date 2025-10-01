{ ... }:

{
  imports = [ 
    ../homebrew/docker.nix
    ../homebrew/todoist.nix
    ../nix/rider.nix
    ../nix/datagrip.nix
  ];

  # Development
  dockerHomebrew.enable = true;
  rider.enable = true;
  datagrip.enable = true;

  # Personal
  todoistHomebrew.enable = true;
}