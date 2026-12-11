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
        builtins.toJSON [
          {
            do = "${brightnessctl} -s set 0";
            undo = "${brightnessctl} -r";
          }
          {
            do = "";
            undo = "noctalia msg session lock";
          }
        ];
    };
  };
}
