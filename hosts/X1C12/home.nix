{ inputs, ... }:

{
  imports = [
    (inputs.import-tree ../../home/desktop)
    ../../home
  ];
  home = {
    username = "yiheng";
    homeDirectory = "/home/yiheng";
    stateVersion = "25.11";
  };
  host = {
    laptop = true;
    location = "china";
  };

  profiles = {
    gaming = {
      enable = true;
      roblox.enable = true;
    };
  };
  programs = {
    fish.enable = true;
  };
  wayland.windowManager.hyprland.enable = true;
}
