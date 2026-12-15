{ self, inputs, ... }:

{
  perSystem =
    {
      self',
      pkgs,
      system,
      ...
    }:
    let
      pkgs-stable = import inputs.nixpkgs-stable {
        inherit system;
        config = import "${self}/common/nixpkgs.nix";
      };
    in
    {
      packages = rec {
        default = self'.packages.nvim;
        ap-dl = pkgs.callPackage ./ap-dl { };
        apcap = pkgs.callPackage ./apcap { };
        cliprust = pkgs.callPackage ./cliprust { };
        clip-drag = pkgs.callPackage ./clip-drag { };
        committer-progress = pkgs.callPackage ./committer-progress { };
        neovim-anywhere = pkgs.callPackage ./neovim-anywhere {
          neovim = self'.packages.nvim;
        };
        ticktick-cracked = pkgs.callPackage ./ticktick-cracked { };
        uuplugin = pkgs.callPackage ./uuplugin { };
        reshade-steam-proton = pkgs.callPackage ./reshade-steam-proton { };
        hidsharpcore-patched = pkgs.callPackage ./hidsharpcore-patched { };
        opentabletdriver-patched = pkgs.callPackage ./opentabletdriver-patched {
          hidsharpcore = hidsharpcore-patched;
        };
        pdf-js = pkgs.callPackage ./pdf-js { };
        pdf-open = pkgs.callPackage ./pdf-open { };
        jujutsu-git-lfs = pkgs.callPackage ./jujutsu-git-lfs { };
        limusic = pkgs.callPackage ./limusic { };
        lecture = pkgs.callPackage ./lecture { };
      }
      // (import ./anki { inherit (pkgs) callPackage; })
      // (import ./firefox-addons { inherit pkgs; })
      // (import ./iosevka { pkgs = pkgs-stable; });
    };
}
