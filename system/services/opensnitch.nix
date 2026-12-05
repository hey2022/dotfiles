{ config, pkgs, ... }:

let
  # HACK: https://github.com/evilsocket/opensnitch/issues/1686
  opensnitch-ebpf = config.boot.kernelPackages.opensnitch-ebpf.override {
    llvmPackages = pkgs.llvmPackages_22;
  };
in
{
  services.opensnitch = {
    enable = true;
    settings = {
      DefaultAction = "allow";
      InterceptUnknown = true;
      Ebpf.ModulesPath = "${opensnitch-ebpf}/etc/opensnitchd";
    };
    rules = {
      "000-allow-all" = {
        name = "000-allow-all";
        enabled = true;
        action = "allow";
        duration = "always";
        operator = {
          type = "simple";
          operand = "true";
          sensitive = false;
          data = "";
        };
      };
    };
  };
}
