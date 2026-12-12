# Shared Home Manager configuration

`default.nix` imports the shared modules below. Changes here affect every host that imports `home/core`.

- `core.nix`: command-line utilities, shell integrations, and Home Manager itself.
- `dev.nix`: development tools.
- `desktop-apps.nix`: desktop applications, with platform conditions for some packages.
- `git.nix`: Git identity from `myvars`, signing, aliases, and related tools.
- `eza.nix`, `tmux.nix`, and `vscode.nix`: individual program settings.
- [`shells`](shells/), [`terminals`](terminals/), and [`nixvim`](nixvim/): grouped program configuration.

The current host imports the optional `desktop-extras.nix` separately. Add packages to the appropriate module and keep platform-specific choices conditional or in a platform module.
