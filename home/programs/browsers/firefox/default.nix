{
  inputs,
  config,
  lib,
  pkgs,
  ...
}:
let
  profile = "default";
  ultimaDefaults =
    let
      collect = lib.concatMap (o: if o ? options then collect o.options else lib.optional (o ? pref) o);
      prefs = collect (lib.importJSON "${inputs.ff-ultima}/ucc.json").options;
    in
    # listToAttrs keeps the first occurrence of duplicated prefs
    lib.listToAttrs (map (o: lib.nameValuePair o.pref (o.on or false)) prefs);
in
{
  imports = [ ./_extensions ];
  programs.firefox = {
    configPath = "${config.xdg.configHome}/mozilla/firefox";
    languagePacks = [
      "en-GB"
      "zh-CN"
    ];
    # https://mozilla.github.io/policy-templates
    policies = {
      Cookies = {
        Allow = [
          "http://127.0.0.1"
          "http://localhost"
          "https://app.element.io"
          "https://devdocs.io"
          "https://s.dunkirk.sh"
        ];
      };
      Extensions.Locked = [
        "leechblockng@proginosko.com"
        "uBlock0@raymondhill.net"
      ];
      PasswordManagerEnabled = false;
      ExtensionSettings =
        lib.genAttrs
          [
            "uBlock0@raymondhill.net"
            "leechblockng@proginosko.com"
            "{3c078156-979c-498b-8990-85f7987dd929}" # Sidebery
          ]
          (_: {
            private_browsing = true;
          });
    };
    nativeMessagingHosts = [ pkgs.keepassxc ];
    profiles.${profile} = {
      isDefault = true;
      settings = ultimaDefaults // {
        # FF Ultima overrides
        "ultima.sidebery.autohide" = false;
        "ultima.theme.default" = false;
        "ultima.theme.catppuccin" = true;
        "ultima.urlbar.float" = false;
        "ultima.urlbar.hide.tracking-protection-icon" = false;

        # Undo FF Ultima's old first-run prefs: remote debugging without a prompt
        "devtools.debugger.remote-enabled" = false;
        "devtools.debugger.prompt-connection" = true;

        "browser.tabs.closeWindowWithLastTab" = false;
        "extensions.autoDisableScopes" = 0;
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
      };
      preConfig = ''
        ${builtins.readFile "${inputs.betterfox}/user.js"}
        ${builtins.readFile "${inputs.firefox-ui-fix}/user.js"}
      '';
      userChrome = config.lib.hm.mkFlakeSymlink ./userChrome.css;
      # Don't use mkFlakeSymlink since Firefox follows the link, so relative @imports would resolve from dotfiles directory
      userContent = ''
        @import url("${inputs.firefox-ui-fix}/userContent.css");
        @import url("${inputs.ff-ultima}/userContent.css");
      '';
      extensions =
        let
          importExtension = path: import path { inherit inputs pkgs lib; };
        in
        lib.mkMerge [
          {
            force = true;
            packages = with pkgs.nur.repos.rycee.firefox-addons; [
              darkreader
              keepassxc-browser
              refined-github
              translate-web-pages
              ublock-origin
              yomitan
              zotero-connector
            ];
          }
          (importExtension ./_extensions/leechblock/default.nix)
          (importExtension ./_extensions/sidebery/default.nix)
          (importExtension ./_extensions/violentmonkey/default.nix)
        ];
      search = {
        force = true;
        default = "unduck";
        privateDefault = "ddg";
        engines = {
          unduck = {
            name = "Unduck";
            urls = [ { template = "https://s.dunkirk.sh?q={searchTerms}"; } ];
          };
        };
      };
    };
  };
  home = {
    file = {
      "${config.programs.firefox.configPath}/${profile}/chrome/firefox-ui-fix" = {
        source = inputs.firefox-ui-fix;
      };
      "${config.programs.firefox.configPath}/${profile}/chrome/ff-ultima" = {
        source = inputs.ff-ultima;
      };
    };
  };
  # HACK: https://github.com/catppuccin/nix/issues/392 IFD
  catppuccin.firefox.enable = false;
  stylix.targets.firefox = {
    enable = true;
    profileNames = [ profile ];
  };
}
