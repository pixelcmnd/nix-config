{ myvars, inputs, ... }: {
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";
    extraSpecialArgs = { inherit inputs myvars; };

    users.${myvars.username} = {
      imports = [
        ../../../home/core
        ../../../home/darwin
        ../../../home/core/desktop-extras.nix
      ];

      home = {
        inherit (myvars) username;
        homeDirectory = "/Users/${myvars.username}";
        stateVersion = "26.11";
      };
    };
  };
}
