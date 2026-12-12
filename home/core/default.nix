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
    ./vscode.nix
    ./tmux.nix
  ];
}
