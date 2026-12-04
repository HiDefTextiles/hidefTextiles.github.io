# HiDef textíll – vefur

Public website of **HiDef textíll**, a research project at Háskóli Íslands led by
Helga Ingimundardóttir, lektor í iðnaðarverkfræði. The site is a set of how-to guides
for textile projects, written in Icelandic. The first project is the Passap E6000
knitting machine, based on the report in the `NSN-2024` submodule.

Built with [Quarto](https://quarto.org) and the HÍ look from
[HI-IDN/quarto-hi](https://github.com/HI-IDN/quarto-hi) (MIT).

## Quickstart

```bash
git clone --recurse-submodules https://github.com/HiDefTextiles/hidefTextiles.github.io.git
cd hidefTextiles.github.io
make preview    # live preview
make render     # build into _site/
make clean
```

Requires Quarto 1.5+. ImageMagick is optional (photos are resized when it is installed).

## Layout

| Path | Purpose |
|---|---|
| `_quarto.yml` | Site config, navigation |
| `index.qmd` | Front page (the only page at the root) |
| `prjonavel/`, `sjonabok/`, `mynsturgerd/` | Topics, each with a landing page and book-like chapters |
| `verkefnid/` | The NSN 2024 project story (all report chapters) |
| `meira/` | General pages from the "Meira" menu: hugbúnaður, nám, orðalisti, heimildir, um, samband, nýtt viðfangsefni, persónuvernd, þýðing. Each keeps a redirect from its old root URL (`aliases:`) |
| `bib/` | `heimildir.bib` (every page cites its source) and the APA style `apa.csl` |
| `img/` | Site images (WebP). `img/hi/` and `styles/` are also copied by the Sjónabók sites (`chrome/sync-chrome.sh`), so keep those paths |
| `styles/` | `hi-site.scss`, `hi-watermark.css` (from quarto-hi), `hidef.scss` and the self-hosted Jost font |
| `consent/` | Cookie consent (Klaro!). The Sjónabók sites copy it with `chrome/sync-chrome.sh`, so keep the path |
| `chrome/` | Shared Sites menu and `sync-chrome.sh` for the Sjónabók sites |
| `_includes/` | HTML added to every page: consent, EU translator, topic-to-topic navigation |
| `filters/` | Lua filters: lazy images, YouTube embeds wait for consent |
| `scripts/` | `sync-assets.sh` (report images and PDF), `compress-images.sh`, `instagram.py` |
| `NSN-2024/` | Submodule: the report the Passap pages are based on |

## Content rules

- Nothing is invented. All content comes from the project reports and repositories.
- Every page ends with a `.hofundur` ("Unnið af") box naming the student who did the work and the report section or repository it is based on. General pages use a `.heimild` box instead.
- New topics follow `meira/nytt-vidfangsefni.qmd`.

## Deploy

Pushing to `main` runs `.github/workflows/deploy.yml`, which checks out the submodule,
renders with Quarto and deploys to GitHub Pages.
