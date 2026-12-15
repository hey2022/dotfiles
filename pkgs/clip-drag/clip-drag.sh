#!/usr/bin/env bash
set -euo pipefail

types=$(wl-paste --list-types)

# Copied files (e.g. from a file manager): drag the originals.
if grep -qx 'text/uri-list' <<<"$types"; then
    mapfile -t files < <(wl-paste --type text/uri-list | tr -d '\r' | grep '^file://' | sed 's|^file://||')
    if ((${#files[@]} > 0)); then
        exec ripdrag -xa "${files[@]}"
    fi
fi

dir=$(mktemp -d "${XDG_RUNTIME_DIR:-/tmp}/clip-drag.XXXXXX")
trap 'rm -rf "$dir"' EXIT
stamp=$(date +%Y%m%d-%H%M%S)

image=$(grep -m1 '^image/' <<<"$types" || true)
if [[ -n $image ]]; then
    ext=${image#image/}
    ext=${ext%%[;+]*}
    if [[ $ext == jpeg ]]; then
        ext=jpg
    fi
    file="$dir/clipboard-$stamp.$ext"
    wl-paste --type "$image" >"$file"
else
    file="$dir/clipboard-$stamp.txt"
    wl-paste --no-newline >"$file"
fi

ripdrag -xa "$file"
