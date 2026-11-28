#!/usr/bin/env sh
set -eu

root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
chrome=${CHROME:-google-chrome}

if ! command -v "$chrome" >/dev/null 2>&1; then
  echo "Chrome/Chromium was not found. Set CHROME to its executable path." >&2
  exit 1
fi

if ! command -v zip >/dev/null 2>&1; then
  echo "The zip utility was not found." >&2
  exit 1
fi

mkdir -p "$root/assets"

for language in fr en; do
  if [ "$language" = fr ]; then
    rider_html="$root/fiche-technique.html"
  else
    rider_html="$root/technical-rider.html"
  fi

  "$chrome" \
    --headless \
    --disable-gpu \
    --no-pdf-header-footer \
    --print-to-pdf="$root/assets/malkavian-press-kit-$language.pdf" \
    "file://$root/press-kit.html?lang=$language"

  "$chrome" \
    --headless \
    --disable-gpu \
    --no-pdf-header-footer \
    --print-to-pdf="$root/assets/malkavian-technical-rider-$language.pdf" \
    "file://$rider_html"

  zip -j -q "$root/assets/malkavian-press-kit-$language.zip" \
    "$root/assets/malkavian-press-kit-$language.pdf" \
    "$root/assets/malkavian-technical-rider-$language.pdf" \
    "$root/assets/malkavian-band.jpg" \
    "$root/assets/malkavian-logo.png" \
    "$root/assets/malkavian-mark.png"
done
