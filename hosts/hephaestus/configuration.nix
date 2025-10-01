{ pkgs, ... }: {

      system.primaryUser = "rafaelcotrim";
	    nixpkgs.config.allowUnfree = true;

      imports = [ ../../modules/groups/work.nix ];

      

      # List packages installed in system profile. To search by name, run:
      # $ nix-env -qaP | grep wget
      environment.systemPackages =
        [ 
          pkgs.vim
	        pkgs.vscode
          pkgs.slack
          # pkgs.dotnetCorePackages.dotnet_9.sdk
          pkgs.dotnetCorePackages.dotnet_8.sdk
          pkgs.yarn
          pkgs.nodejs_24
          pkgs.kubectl
          pkgs.k9s
          pkgs.sops
          pkgs.obsidian
          (pkgs.azure-cli.withExtensions [ pkgs.azure-cli.extensions.aks-preview ])
          pkgs.jinja2-cli
        ];

      homebrew = {
        enable = true;
        casks = [
          "zoom"
          "webex"
          "font-fira-code"
          "microsoft-teams"
          "azure-data-studio"
        ];

        # onActivation.cleanup = "zap";
      };

      # Necessary for using flakes on this system.
      nix.settings.experimental-features = "nix-command flakes";

      # Enable alternative shell support in nix-darwin.
      # programs.fish.enable = true;

      # Set Git commit hash for darwin-version.
      system.configurationRevision = null; # self.rev or self.dirtyRev or null;

      # Used for backwards compatibility, please read the changelog before changing.
      # $ darwin-rebuild changelog
      system.stateVersion = 6;

      # The platform the configuration will be used on.
      nixpkgs.hostPlatform = "aarch64-darwin";
}