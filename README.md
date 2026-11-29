# Malkavian EPK

A static, single-page electronic press kit for Malkavian, a death/thrash metal band.
The page opens in French by default; use the **FR / EN** switch in the sticky top bar to change languages. Share `?lang=en` or `?lang=fr` at the end of the page URL to open directly in that language. Choosing a language updates the URL so it can be copied and shared.

## Preview locally

From the repository root, run:

```sh
python3 -m http.server 8000
```

Then open [http://localhost:8000](http://localhost:8000). The site has no build step or external dependencies. Google Fonts and the embedded YouTube and Bandcamp players require an internet connection; the supplied images and language toggle are local.

## How to update shows

Edit [`shows.js`](shows.js) with a text editor or directly on GitHub. It contains a single list in JSON format, wrapped in `const shows =` and `;` so it also works when generating PDFs locally. Add, change, or remove entries in the list:

```js
{ "date": "2027-05-21", "name": "Festival name", "place": "City" }
```

Use the date format `YYYY-MM-DD`, keep double quotes around the text, and separate entries with commas. The site sorts shows from newest to oldest and displays past and future shows. An optional bilingual detail can be added as `"detail": { "fr": "Scène Altar", "en": "Altar Stage" }`; provide both languages. Save and commit the file to `main` to update the site on GitHub Pages; no AI or token is needed.

The HTML press kit uses the same list. The downloadable PDFs and ZIPs are static: regenerate them with the command below and commit the updated files whenever the shows change.

## Press-kit downloads

Download a complete French or English ZIP pack from the **Downloads** section. Each pack contains its matching press-kit PDF and technical-rider PDF, the band photo, and both logos. The rider pages are also available from the EPK.

The press-kit PDFs include the bio, full concert list, and clickable Bandcamp/YouTube previews. To regenerate the PDFs and ZIP packs after updating the site:

```sh
sh scripts/build-press-kits.sh
```

This requires Google Chrome or Chromium and the `zip` utility on your `PATH`. Set `CHROME` to the browser executable if it has a different name.

The technical rider is available in [French](fiche-technique.html) and [English](technical-rider.html); both are also linked from the EPK downloads section.
