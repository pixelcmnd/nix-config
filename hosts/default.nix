{
  self,
  inputs,
}: let
  inherit (import ./mk-host.nix {inherit self inputs;}) mkDarwin mkNixos;

  darwinDesktopHome = [
    ../home/core
    ../home/dev
    ../home/desktop
    ../home/darwin
  ];

  nixosDesktopHome = [
    ../home/core
    ../home/dev
    ../home/desktop
    ../home/nixos
  ];
in {
  darwinConfigurations = {
    "pixel@morphine" = mkDarwin {
      hostDir = ./aarch64-darwin/morphine;
      homeModules = darwinDesktopHome;
    };
  };

  nixosConfigurations = {
    "pixel@vm" = mkNixos {
      hostDir = ./x86_64-linux/vm;
      homeModules = [
        ../home/core
        # Uncomment for Nix tools and language toolchains:
        # ../home/dev
      ];
    };
    "pixel@linux-amd64" = mkNixos {
      hostDir = ./x86_64-linux/desktop-example;
      homeModules = nixosDesktopHome;
    };
    "pixel@linux-arm64" = mkNixos {
      hostDir = ./aarch64-linux/desktop-example;
      homeModules = nixosDesktopHome;
    };
  };
}
