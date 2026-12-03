#!/usr/bin/env sh
set -eu

root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
chrome=${CHROME:-google-chrome}

if ! command -v "$chrome" >/dev/null 2>&1; then
  echo "Chrome/Chromium was not found. Set CHROME to its executable path." >&2
  exit 1
fi

for tool in zip gs pdfinfo; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    echo "Required tool not found: $tool" >&2
    exit 1
  fi
done

mkdir -p "$root/assets"
tmp=$(mktemp -d)
trap 'rm -f "$tmp/press-kit-fr.pdf" "$tmp/press-kit-en.pdf" "$tmp/rendered.html"; rmdir "$tmp"' EXIT

for language in fr en; do
  if [ "$language" = fr ]; then
    rider_html="$root/fiche-technique.html"
  else
    rider_html="$root/technical-rider.html"
  fi

  "$chrome" --headless --disable-gpu --dump-dom \
    "file://$root/press-kit.html?lang=$language" > "$tmp/rendered.html"
  if ! grep -q "data-press-kit-ready=\"$language\"" "$tmp/rendered.html"; then
    echo "Press kit did not finish rendering ($language)." >&2
    exit 1
  fi

  "$chrome" \
    --headless \
    --disable-gpu \
    --no-pdf-header-footer \
    --print-to-pdf="$tmp/press-kit-$language.pdf" \
    "file://$root/press-kit.html?lang=$language"

  gs -q -sDEVICE=pdfwrite -dCompatibilityLevel=1.5 -dPDFSETTINGS=/ebook \
    -dBATCH -dNOPAUSE \
    -sOutputFile="$root/assets/malkavian-press-kit-$language.pdf" \
    "$tmp/press-kit-$language.pdf"

  size=$(wc -c < "$root/assets/malkavian-press-kit-$language.pdf")
  if [ "$size" -ge 2000000 ]; then
    echo "Press kit PDF ($language) exceeds the 2 MB limit: $size bytes" >&2
    exit 1
  fi
  pages=$(pdfinfo "$root/assets/malkavian-press-kit-$language.pdf" | awk '/^Pages:/ {print $2}')
  if [ "$pages" != 1 ]; then
    echo "Press kit PDF ($language) must fit on one page; got $pages." >&2
    exit 1
  fi

  if [ "${REBUILD_RIDERS:-0}" = 1 ]; then
    "$chrome" \
      --headless \
      --disable-gpu \
      --no-pdf-header-footer \
      --print-to-pdf="$root/assets/malkavian-technical-rider-$language.pdf" \
      "file://$rider_html"
  fi
  if [ ! -f "$root/assets/malkavian-technical-rider-$language.pdf" ]; then
    echo "Missing technical rider PDF ($language); run with REBUILD_RIDERS=1." >&2
    exit 1
  fi

  rm -f "$root/assets/malkavian-press-kit-$language.zip"
  zip -j -q "$root/assets/malkavian-press-kit-$language.zip" \
    "$root/assets/malkavian-press-kit-$language.pdf" \
    "$root/assets/malkavian-technical-rider-$language.pdf" \
    "$root/assets/malkavian-band.png" \
    "$root/assets/malkavian-logo.png" \
    "$root/assets/malkavian-logo-2026.png" \
    "$root/assets/malkavian-logo-black-transparent-shadow.png" \
    "$root/assets/malkavian-logo-black-transparent.png" \
    "$root/assets/malkavian-mark.png" \
    "$root/assets/malkavian-mark-black.png"
done
