{
  writeShellApplication,
  coreutils,
  gnused,
  pipewire,
  wireplumber,
  whisper-cpp-vulkan,
  ffmpeg,
}:

writeShellApplication {
  name = "lecture";
  runtimeInputs = [
    coreutils
    gnused
    pipewire
    wireplumber
    whisper-cpp-vulkan
    ffmpeg
  ];
  text = builtins.readFile ./lecture.sh;
}
