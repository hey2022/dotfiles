{
  jujutsu,
  fetchFromGitHub,
  rustPlatform,
}:

# HACK: git-lfs: add ability to ignore files based on git attributes https://github.com/jj-vcs/jj/pull/9635
jujutsu.overrideAttrs rec {
  version = "0.48.0";
  src = fetchFromGitHub {
    owner = "jj-vcs";
    repo = "jj";
    rev = "sbarfurth/push-uulvmqxnpmzk";
    hash = "sha256-tZnTDCoiTCUAdK0x8j4zCRCIAGs/iMuNo9OY74iWcJ0=";
  };
  cargoDeps = rustPlatform.fetchCargoVendor {
    inherit src;
    hash = "sha256-KQ8IGI4gjYmY/YmvsS6VZrrJdnG9sHMa0zxUoXh4X30=";
  };
}
