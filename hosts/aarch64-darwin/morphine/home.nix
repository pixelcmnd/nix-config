{ myvars, ... }: {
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
}
