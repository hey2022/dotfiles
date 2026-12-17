{
  inputs,
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    (inputs.import-tree [
      ../modules/nixos
      ./profiles
      ./programs
      ./services
    ])
    ./auto-upgrade.nix
    ./bluetooth.nix
    ./boot
    ./flatpak.nix
    ./groups.nix
    ./hardware
    ./network
    ./nix-ld.nix
    ./nix.nix
    ./power
    ./security
    ./shell
    ./sops-nix.nix
    ./ssh.nix
    ./virtualisation
    inputs.nix-topology.nixosModules.default
  ];
  options = {
    host = {
      laptop = lib.mkOption {
        type = lib.types.bool;
        default = false;
        description = "Whether the host is a laptop";
      };
      address = lib.mkOption {
        type = lib.types.str;
        default = "${config.networking.hostName}.taila6842.ts.net";
        description = "Host address";
      };
      desktop = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = "Whether the host is a desktop";
      };
      location = lib.mkOption {
        type = lib.types.nullOr lib.types.str;
        default = null;
        description = "Country where the host is used, as a lowercase name";
      };
    };
  };
  config = {
    _module.args.pkgs-stable = import inputs.nixpkgs-stable {
      inherit (pkgs.stdenv.hostPlatform) system;
      inherit (config.nixpkgs) config;
    };
  };
}
