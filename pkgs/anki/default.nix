{ callPackage, ... }:

{
  ajt-autocopy = callPackage ./ajt-autocopy { };
  anki-stylusdraw = callPackage ./anki-stylusdraw { };
  anking-notes-addon = callPackage ./anking-notes-addon { };
  mds-time-left = callPackage ./mds-time-left { };
  personal = callPackage ./personal { };
  search-stats-extended = callPackage ./search-stats-extended { };
  search-stats-extended-bin = callPackage ./search-stats-extended-bin { };
}
