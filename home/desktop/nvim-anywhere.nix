{
  inputs,
  pkgs,
  ...
}: {
  imports = [
    inputs.nvim-anywhere.homeManagerModules.default
  ];

  programs.nvim-anywhere.enable = pkgs.stdenv.hostPlatform.isDarwin;
}
