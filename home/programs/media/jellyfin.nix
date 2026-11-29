{
  config,
  lib,
  pkgs,
  ...
}:

{
  config = lib.mkIf config.profiles.entertainment.enable {
    home.packages = with pkgs; [
      jellyfin-media-player
    ];
  };
}
