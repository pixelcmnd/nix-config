{inputs, ...}: {
  imports = [
    inputs.nixvim.homeModules.nixvim
  ];

  programs.nixvim = {
    enable = true;
    defaultEditor = true;

    imports = [
      ./options.nix
      ./keymaps.nix
      ./plugins.nix
      ./languages.nix
    ];

    # Set here so nixd evaluates against this flake's pinned nixpkgs rather than nixvim's.
    lsp.servers.nixd.config.settings.nixd.nixpkgs.expr = "import ${inputs.nixpkgs} { }";
  };
}
