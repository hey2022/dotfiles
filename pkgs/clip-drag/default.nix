{
  writeShellApplication,
  coreutils,
  gnugrep,
  gnused,
  ripdrag,
  wl-clipboard,
}:

writeShellApplication {
  name = "clip-drag";
  runtimeInputs = [
    coreutils
    gnugrep
    gnused
    ripdrag
    wl-clipboard
  ];
  text = builtins.readFile ./clip-drag.sh;
}
