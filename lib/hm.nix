{
  inputs,
  config,
  lib,
  ...
}:
{
  config.lib.hm = rec {
    flakePath = path: config.home.dotfiles + lib.removePrefix (toString inputs.self) (toString path);
    mkFlakeSymlink = path: config.lib.file.mkOutOfStoreSymlink (flakePath path);
  };
}
