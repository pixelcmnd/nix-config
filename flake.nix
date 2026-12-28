{
  description = "Cross-platform Nix configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    nixvim.url = "github:nix-community/nixvim";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nvim-anywhere = {
      url = "github:pixelcmnd/nvim-anywhere";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-extras = {
      url = "github:pixelcmnd/nix-extras";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {self, ...} @ inputs: let
    hosts = import ./hosts {inherit self inputs;};

    systems = [
      "aarch64-darwin"
      "x86_64-linux"
      "aarch64-linux"
    ];

    forAllSystems = inputs.nixpkgs.lib.genAttrs systems;
  in {
    inherit (hosts) nixosConfigurations darwinConfigurations;

    formatter = forAllSystems (system: inputs.nixpkgs.legacyPackages.${system}.alejandra);
  };
}
