{ config, ... }:

{
  services.skwd-deck.enable = true;
  xdg.configFile."skwd-wall-v2/config.json".source = config.lib.hm.mkFlakeSymlink ./config.json;
}
