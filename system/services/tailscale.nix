{
  services.tailscale = {
    enable = true;
    openFirewall = true;
    extraSetFlags = [ "--operator=yiheng" ];
  };
  networking.firewall.trustedInterfaces = [ "tailscale0" ];
}
