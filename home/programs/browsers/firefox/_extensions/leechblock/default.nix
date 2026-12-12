{ pkgs, lib, ... }:

let
  everyDay = lib.replicate 7 true;

  feeds = [
    "instagram.com"
    "reddit.com"
    "x.com"
  ];

  delay = secs: allowMins: {
    times = "0000-2400";
    blockURL = "delayed.html?$S&$U";
    delaySecs = secs;
    delayAllowMins = allowMins;
    days = everyDay;
  };

  # Order matters: the first blocking set's page is shown, so hard limits go before delays
  sets = [
    {
      sites = feeds;
      options = {
        limitMins = "10";
        limitPeriod = "3600";
        days = everyDay;
      };
    }
    {
      sites = feeds;
      options = delay "60" "5";
    }
    {
      sites = [ "discord.com" ];
      options = delay "30" "10";
    }
    {
      sites = [ "youtube.com" ];
      options = delay "60" "30";
    }
  ];

  mkRegexp =
    sites: "^https?://([^/]*\\.)?(${lib.concatMapStringsSep "|" lib.escapeRegex sites})([/:?#]|$)";

  mkSet =
    n: set:
    lib.mapAttrs' (name: lib.nameValuePair "${name}${toString n}") (
      { regexpBlock = mkRegexp set.sites; } // set.options
    );
in
{
  packages = [ pkgs.nur.repos.rycee.firefox-addons.leechblock-ng ];
  settings."leechblockng@proginosko.com".settings = {
    numSets = toString (lib.length sets);
    oa = "2";
  }
  // lib.mergeAttrsList (lib.imap1 mkSet sets);
}
