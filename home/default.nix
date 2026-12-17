{
  inputs,
  config,
  lib,
  ...
}:
{
  imports = [
    (inputs.import-tree [
      ../modules/home-manager
      ./profiles
      ./programs
      ./services
      ./shell
    ])
    ../lib/hm.nix
    ./auto-upgrade.nix
    ./dev
    ./fonts.nix
    ./nix.nix
    ./non-nixos.nix
    ./sops-nix.nix
  ];
  options = {
    home.dotfiles = lib.mkOption {
      type = lib.types.path;
      apply = toString;
      default = "${config.home.homeDirectory}/.dotfiles";
      description = "Location of the dotfiles";
    };
    host = {
      isNixOS = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = "Whether the system is running NixOS";
      };
      laptop = lib.mkOption {
        type = lib.types.bool;
        default = false;
        description = "Whether the host is a laptop";
      };
      location = lib.mkOption {
        type = lib.types.nullOr lib.types.str;
        default = null;
        description = "Country where the host is used, as a lowercase name";
      };
    };
  };
  config = {
    programs.home-manager.enable = true;
  };
}
