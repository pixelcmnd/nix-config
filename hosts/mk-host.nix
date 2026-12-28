{
  self,
  inputs,
}: let
  sharedVars = import ../vars.nix;

  mkCommonSystem = myvars: {
    nixpkgs.config.allowUnfree = true;
    nix.settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      trusted-users = [
        "root"
        myvars.username
      ];
    };
    system.configurationRevision = self.rev or self.dirtyRev or null;
  };

  mkHomeManager = {
    myvars,
    homeDirectory,
    homeModules,
  }: {
    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      backupFileExtension = "backup";
      extraSpecialArgs = {inherit inputs myvars;};

      users.${myvars.username} = {
        imports = homeModules;

        home = {
          inherit (myvars) username;
          inherit homeDirectory;
          stateVersion = "26.11";
        };
      };
    };
  };

  mkSystem = {
    systemFn,
    homeManagerModule,
    homePrefix,
    extraModules ? [],
  }: {
    hostDir,
    homeModules,
  }: let
    myvars = sharedVars // (import (hostDir + "/vars.nix"));
  in
    systemFn {
      system = myvars.platform;
      specialArgs = {inherit self inputs myvars;};
      modules =
        [
          homeManagerModule
          (mkCommonSystem myvars)
          (mkHomeManager {
            inherit myvars homeModules;
            homeDirectory = "${homePrefix}/${myvars.username}";
          })
        ]
        ++ extraModules
        ++ [hostDir];
    };
in {
  mkDarwin = mkSystem {
    systemFn = inputs.nix-darwin.lib.darwinSystem;
    homeManagerModule = inputs.home-manager.darwinModules.home-manager;
    homePrefix = "/Users";
  };

  mkNixos = mkSystem {
    systemFn = inputs.nixpkgs.lib.nixosSystem;
    homeManagerModule = inputs.home-manager.nixosModules.home-manager;
    homePrefix = "/home";
    extraModules = [./nixos-common.nix];
  };
}
