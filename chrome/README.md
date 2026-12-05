# Shared header and footer

The HiDef textíll site and the Sjónabók sites (gallery at
https://sjonabok.github.io/, Sjónabókarstafróf at https://sjonabok.github.io/stafrof/)
share one look. This repository is the source; the other sites copy from it
with `sync-chrome.sh` (`make sync-chrome` in their repos).

Shared, copied as is:

- `styles/hi-site.scss`, `styles/hidef.scss`, `styles/hi-watermark.css`: HÍ theme,
  including the outlined search box in the navbar
- `img/hi/`: favicon and HÍ logos (the logo is in the header only, not the footer)
- `consent/`: cookie notice (Klaro!). The choice is stored per domain, so the
  Sjónabók sites share one choice and this site asks separately.
- `chrome/sites-menu.yml`: the Sites menu and search box, merged into each
  Sjónabók site's `_quarto.yml` through `metadata-files: [_sites.yml]`.
  The Icelandic copy ("Vefir") is in this site's `_quarto.yml`; keep both in step.
- `chrome/machine-translate.html`: points the Translate menu's Google Translate
  links at the page being read (source language = the page's `lang`). Copied to
  `machine-translate.html` and listed under `include-after-body`. The Sjónabók
  menu (from English, with Íslenska) is in `sites-menu.yml`; this site's menu
  (from Icelandic, with English) is in its `_quarto.yml`.

Per site, in its own `_quarto.yml` (same pattern everywhere):

- Footer left: one credit sentence. The two Sjónabók sites mirror each other:
  "<Patterns|Alphabets> from historical pattern books and manuscripts, 16th to
  19th century. The originals are in the public domain. <Charts and new
  variations|Fonts and charts> by Helga Ingimundardóttir, Háskóli Íslands
  (HiDef Textiles), CC BY 4.0."
- Footer right: References, Report an issue, Privacy, Cookie settings, then the
  HiDef Textiles Instagram and Facebook icons and GitHub (that site's repo).
  Here in Icelandic: Heimildir, Senda ábendingu, Persónuvernd, Vafrakökur.
- No GitHub icon in the header.
