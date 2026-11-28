# Malkavian EPK

A static, single-page electronic press kit for Malkavian, a death/thrash metal band.
The page opens in French by default; use the **FR / EN** switch in the sticky top bar to change languages.

## Preview locally

From the repository root, run:

```sh
python3 -m http.server 8000
```

Then open [http://localhost:8000](http://localhost:8000). The site has no build step or external dependencies. Google Fonts and the embedded YouTube and Bandcamp players require an internet connection; the supplied images and language toggle are local.

## Press-kit downloads

Download a complete French or English ZIP pack from the **Downloads** section. Each pack contains its matching press-kit PDF and technical-rider PDF, the band photo, and both logos. The rider pages are also available from the EPK.

The press-kit PDFs include the bio, full concert list, and clickable Bandcamp/YouTube previews. To regenerate the PDFs and ZIP packs after updating the site:

```sh
sh scripts/build-press-kits.sh
```

This requires Google Chrome or Chromium and the `zip` utility on your `PATH`. Set `CHROME` to the browser executable if it has a different name.

The technical rider is available in [French](fiche-technique.html) and [English](technical-rider.html); both are also linked from the EPK downloads section.

## Publish with GitHub Pages

In the repository's **Settings → Pages**, choose **Deploy from a branch**, select the branch and `/ (root)` folder containing this site, and save. `index.html` is the entry point.

The supplied band photo and both logo files are in `assets/`. The isolated mark in the header is a transparent PNG made from the supplied small logo; the original wordmark is preserved as a separate press download. The browser tab uses a separate dark-backed favicon for contrast.
