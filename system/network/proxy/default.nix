{ config, lib, ... }:
{
  imports = [
    ./mihomo
    ./mullvad
  ];

  services.mihomo.enable = lib.mkDefault (config.host.location == "china");
}
