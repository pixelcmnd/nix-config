_: {
  homebrew = {
    enable = true;
    enableZshIntegration = true;
    enableBashIntegration = true;

    brews = [
      "exercism"
      "nohajc/anylinuxfs/anylinuxfs"
      "incoai/tap/splash"
      "acsandmann/tap/menuanywhere"
      "acsandmann/tap/rift"

      {
        name = "acsandmann/tap/riftborders";
        restart_service = "changed";
      }
      {
        name = "acsandmann/tap/rift";
        restart_service = "changed";
      }
    ];

    casks = [
      "anki"
      "affinity"
      "blackhole-2ch"
      "calibre"
      "crisp"
      "docker-desktop"
      "notprotonnot/notproton/notproton"
      "openmtp"
      "vorssaint"
      "zen"
    ];
  };
}
