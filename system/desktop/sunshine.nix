{ lib, pkgs, ... }:

{
  services.sunshine = {
    enable = true;
    capSysAdmin = true;
    settings = {
      global_prep_cmd =
        let
          brightnessctl = lib.getExe pkgs.brightnessctl;
        in
        # `do`s run top to bottom, `undo`s bottom to top
        builtins.toJSON [
          {
            do = "${brightnessctl} -s set 0";
            undo = "${brightnessctl} -r";
          }
          {
            do = ''hyprctl dispatch "hl.dsp.dpms({action='enable'})"'';
            undo = ''hyprctl dispatch "hl.dsp.dpms({action='disable'})"'';
          }
          {
            do = "";
            undo = "noctalia msg session lock";
          }
        ];
    };
  };
}
