{ ... }: {
  imports = [
    ./shells
    ./terminals
    ./nixvim

    ./core.nix
    ./desktop-apps.nix
    ./dev.nix
    ./eza.nix
    ./git.nix
    ./zellij.nix
    ./vscode.nix
  ];
}
