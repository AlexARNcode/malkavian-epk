# Malkavian EPK

A static, single-page electronic press kit for Malkavian, a death/thrash metal band.
The page opens in French by default; use the **FR / EN** switch in the sticky top bar to change languages. Share `?lang=en` or `?lang=fr` at the end of the page URL to open directly in that language. Choosing a language updates the URL so it can be copied and shared.

Link directly to a section by appending its anchor: `#about` (bio), `#presse` (press), `#media`, `#shows`, `#downloads`, or `#contact`. Combine it with a language by placing the language first, for example `?lang=en#shows`.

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

The HTML press kit uses the same list. On GitHub Pages, the PDF and ZIP downloads are regenerated automatically whenever `main` is deployed by the workflow below.

## Press-kit downloads

Download a complete French or English ZIP pack from the **Downloads** section. Each pack contains its matching press-kit PDF and technical-rider PDF, the band photo, all four transparent wordmark variants and the white and black band emblems. The black transparent visuals are derived from the corresponding white transparent versions. The rider pages are also available from the EPK.

The PDFs share the site's bio, concert list, press quotes and article links, booking email, social links and media links. Edit the bio, translations, press sources and links in `script.js`, and concerts in `shows.js`. The PDF also links to the site's downloadable resources. The HTML fallback text in `index.html` and `press-kit.html` should also be updated when changing the French bio.

The GitHub Actions workflow [`.github/workflows/pages.yml`](.github/workflows/pages.yml) builds compressed PDFs and ZIPs for every push to `main`, then deploys them together with the site. **One-time setup:** in the repository's Settings → Pages → Build and deployment, select **GitHub Actions** as the source after the workflow is on `main`. Until then, Pages publishes the files committed to `main` instead, so automatic regeneration is not active. The workflow does not commit its generated files back to the repository.

To regenerate the PDFs and ZIP packs locally:

```sh
sh scripts/build-press-kits.sh
```

This requires Google Chrome or Chromium, Ghostscript (`gs`), `pdfinfo` (Poppler), and `zip` on your `PATH`. Set `CHROME` to the browser executable if it has a different name. The build fails if a press-kit PDF exceeds 2,000,000 bytes or no longer fits on one page. Local generated files are not updated automatically; run the command before testing downloads locally.

The technical and hospitality rider is available in [French](fiche-technique.html) and [English](technical-rider.html); both are also linked from the EPK downloads section. Its PDFs are maintained separately: after editing a rider, run `REBUILD_RIDERS=1 sh scripts/build-press-kits.sh`, check the output (including its fonts, which require internet access), and commit the updated rider PDFs.
