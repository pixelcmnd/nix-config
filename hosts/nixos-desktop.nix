{pkgs, ...}: {
  programs.umbriel.enable = true;

  hardware.bluetooth.enable = true;

  services = {
    power-profiles-daemon.enable = true;
    upower.enable = true;
  };

  fonts.packages = [pkgs.nerd-fonts.jetbrains-mono];
}
