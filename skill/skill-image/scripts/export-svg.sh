#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'USAGE'
Usage:
  export-svg.sh <input.svg|input-directory> <output-directory> [width]

Exports one SVG or every top-level SVG in a directory to PNG.
Renderer priority: rsvg-convert, ImageMagick, macOS sips.
USAGE
}

input="${1:-}"
output_dir="${2:-}"
width="${3:-}"

if [[ -z "$input" || -z "$output_dir" ]]; then
  usage >&2
  exit 2
fi

if [[ -n "$width" && ! "$width" =~ ^[1-9][0-9]*$ ]]; then
  echo "error: width must be a positive integer" >&2
  exit 2
fi

if command -v rsvg-convert >/dev/null 2>&1; then
  renderer="rsvg-convert"
elif command -v magick >/dev/null 2>&1; then
  renderer="magick"
elif command -v convert >/dev/null 2>&1; then
  renderer="convert"
elif command -v sips >/dev/null 2>&1; then
  renderer="sips"
else
  echo "error: install rsvg-convert or ImageMagick; macOS may use sips" >&2
  exit 1
fi

mkdir -p "$output_dir"

export_one() {
  local source="$1"
  local name destination
  name="$(basename "${source%.svg}")"
  destination="$output_dir/$name.png"

  case "$renderer" in
    rsvg-convert)
      if [[ -n "$width" ]]; then
        rsvg-convert -w "$width" -o "$destination" "$source"
      else
        rsvg-convert -o "$destination" "$source"
      fi
      ;;
    magick)
      if [[ -n "$width" ]]; then
        magick "$source" -resize "${width}x" "$destination"
      else
        magick "$source" "$destination"
      fi
      ;;
    convert)
      if [[ -n "$width" ]]; then
        convert "$source" -resize "${width}x" "$destination"
      else
        convert "$source" "$destination"
      fi
      ;;
    sips)
      sips -s format png "$source" --out "$destination" >/dev/null
      if [[ -n "$width" ]]; then
        sips --resampleWidth "$width" "$destination" >/dev/null
      fi
      ;;
  esac

  printf '%s\n' "$destination"
}

if [[ -f "$input" ]]; then
  case "$input" in
    *.svg) export_one "$input" ;;
    *) echo "error: input file must end in .svg" >&2; exit 2 ;;
  esac
elif [[ -d "$input" ]]; then
  shopt -s nullglob
  sources=("$input"/*.svg)
  if [[ "${#sources[@]}" -eq 0 ]]; then
    echo "error: no top-level SVG files found in $input" >&2
    exit 1
  fi
  for source in "${sources[@]}"; do
    export_one "$source"
  done
else
  echo "error: input does not exist: $input" >&2
  exit 1
fi
