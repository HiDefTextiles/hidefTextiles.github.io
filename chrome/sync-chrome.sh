#!/bin/sh
# Copy the shared look (HÍ theme, logos, cookie consent, Translate and Sites menus) from the
# HiDef textíll site into a Sjónabók site, so the header and footer stay in
# sync. Run from the site's Quarto folder (the one with _quarto.yml):
#   sh scripts/sync-chrome.sh            or   make sync-chrome
# Site-specific files (gallery.scss, footer text in _quarto.yml) are not touched.
set -eu
base=https://raw.githubusercontent.com/HiDefTextiles/hidefTextiles.github.io/main
get() { mkdir -p "$(dirname "$2")"; curl -fsSL "$base/$1" -o "$2"; echo "updated $2"; }

for f in styles/hi-site.scss styles/hidef.scss styles/hi-watermark.css \
         img/hi/favicon.svg img/hi/hi_logo.svg img/hi/hi_named_logo-en.svg \
         consent/klaro.js consent/klaro.css consent/LICENSE-klaro \
         consent/consent.js consent/hidef-klaro.css; do
  get "$f" "$f"
done
get chrome/sites-menu.yml _sites.yml
get chrome/machine-translate.html machine-translate.html
get chrome/sync-chrome.sh scripts/sync-chrome.sh
