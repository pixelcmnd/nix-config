{
  myvars,
  pkgs,
  ...
}: {
  # Replace with your generated hardware-configuration.nix on a real machine.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  fileSystems."/" = {
    device = "/dev/disk/by-label/nixos";
    fsType = "ext4";
  };

  networking = {
    inherit (myvars) hostName;
    networkmanager.enable = true;
  };

  time.timeZone = "UTC";
  i18n.defaultLocale = "en_US.UTF-8";

  users.users.${myvars.username} = {
    isNormalUser = true;
    description = myvars.userfullname;
    extraGroups = [
      "wheel"
      "networkmanager"
    ];
    openssh.authorizedKeys.keys = myvars.mainSshAuthorizedKeys;
    shell = pkgs.zsh;
  };

  programs.zsh.enable = true;

  services.openssh = {
    enable = true;
    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = false;
    };
  };

  system.stateVersion = "26.11";
}
