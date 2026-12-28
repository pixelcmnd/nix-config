{pkgs, ...}: {
  home.packages = with pkgs; [
    mpv # General-purpose media player, fork of MPlayer and mplayer2
    yt-dlp # Feature-rich command-line audio/video downloader
    exiftool # Tool to read, write and edit EXIF meta information
    ffmpeg # Complete, cross-platform solution to record, convert and stream audio and video
    imagemagick # Software suite to create, edit, compose, or convert bitmap images
  ];
}
