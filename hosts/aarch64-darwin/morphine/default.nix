{
  self,
  inputs,
  ...
}:
let
  sharedVars = import ../../../vars.nix;
  hostVars = import ./vars.nix;
  myvars = sharedVars // hostVars;
  pkgs = inputs.nixpkgs.legacyPackages.${myvars.platform};
in
inputs.nix-darwin.lib.darwinSystem {
  system = myvars.platform;
  specialArgs = { inherit inputs myvars; };

  modules = [
    inputs.home-manager.darwinModules.home-manager
    {
      nixpkgs.config.allowUnfree = true;

      nix.settings = {
        experimental-features = "nix-command flakes";
        sandbox = "relaxed";
        trusted-users = [
          "root"
          myvars.username
        ];
      };

      system = {
        # Set Git commit hash for darwin-version.
        configurationRevision = self.rev or self.dirtyRev or null;
        stateVersion = 6;
        primaryUser = myvars.username;
      };

      users.users.${myvars.username} = {
        home = "/Users/${myvars.username}";
        shell = pkgs.zsh;
      };

      security.pam.services.sudo_local.touchIdAuth = true;

      fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];

      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        backupFileExtension = "backup";
        extraSpecialArgs = { inherit inputs myvars; };
        users.${myvars.username} = import ./home.nix;
      };
    }

    ./homebrew.nix
  ];
}
