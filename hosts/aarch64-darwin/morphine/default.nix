{
  myvars,
  pkgs,
  ...
}: {
  imports = [./homebrew.nix];

  nix.settings.sandbox = "relaxed";

  system = {
    stateVersion = 6;
    primaryUser = myvars.username;
  };

  users.users.${myvars.username} = {
    home = "/Users/${myvars.username}";
    shell = pkgs.zsh;
  };

  security.pam.services.sudo_local.touchIdAuth = true;

  fonts.packages = [pkgs.nerd-fonts.jetbrains-mono];
}
