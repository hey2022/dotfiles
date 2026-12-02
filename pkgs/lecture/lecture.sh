#!/usr/bin/env bash

set -euo pipefail

model="${XDG_DATA_HOME:-$HOME/.local/share}/whisper/ggml-large-v3-turbo-q5_0.bin"

usage() {
  cat >&2 <<USAGE
usage:
  lecture record [NAME]       record the default mic to NAME.flac (default: lecture_DATE.flac)
  lecture transcribe FILE     transcribe with whisper to FILE.txt
  lecture archive FILE        convert to 32k Opus as FILE.opus
USAGE
  exit 1
}

record() {
  local out="${1:-lecture-$(date +%Y-%m-%d_%H-%M)}.flac"
  local mic
  mic=$(wpctl inspect @DEFAULT_AUDIO_SOURCE@ | sed -n 's/.*node\.description = "\(.*\)"/\1/p')
  echo "mic:    $mic"
  echo "output: $out"
  echo "recording... Ctrl+C to stop"
  # Let Ctrl+C stop pw-record without killing this script, so the summary prints.
  trap ':' INT
  pw-record --channels 1 "$out" || true
  trap - INT
  echo
  echo "saved: $out ($(du -h "$out" | cut -f1))"
}

transcribe() {
  [ "$#" -eq 1 ] || usage
  whisper-cli -m "$model" -otxt -of "${1%.*}" -f "$1"
}

archive() {
  [ "$#" -eq 1 ] || usage
  ffmpeg -i "$1" -b:a 32k "${1%.*}.opus"
}

cmd="${1:-}"
[ "$#" -gt 0 ] && shift
case "$cmd" in
  record) record "$@" ;;
  transcribe) transcribe "$@" ;;
  archive) archive "$@" ;;
  *) usage ;;
esac
