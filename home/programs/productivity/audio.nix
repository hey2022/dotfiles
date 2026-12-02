{
  config,
  lib,
  pkgs,
  pkgs-local,
  ...
}:

{
  config = lib.mkIf config.profiles.productivity.enable {
    home.packages = with pkgs; [
      audacity
      whisper-cpp-vulkan
      pkgs-local.lecture
    ];
    xdg.dataFile."whisper/ggml-large-v3-turbo-q5_0.bin" = {
      source = pkgs.fetchurl {
        url = "https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-large-v3-turbo-q5_0.bin";
        hash = "sha256-OUIhcJzVrR9AxG5gMcphvOiJMebgiMGIKUxtWlX/p+I=";
      };
    };
    home.shellAliases = {
      whisper = "whisper-cli -m ${config.xdg.dataHome}/whisper/ggml-large-v3-turbo-q5_0.bin";
    };
  };
}
