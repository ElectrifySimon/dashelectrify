#!/usr/bin/env bash
# Build the gated single-file page: gated/index.html, encrypted with Staticrypt.
set -euo pipefail
cd "$(dirname "$0")"

python3 build.py

rm -rf gated
mkdir -p gated/vendor
cp build/index.html gated/index.html
cp vendor/echarts.min.js gated/vendor/
cp -r vendor/fonts gated/vendor/

npx --yes staticrypt@3.5.4 gated/index.html \
  --password "electrify" \
  --directory gated \
  --remember 0 \
  --short \
  --template gate-template.html \
  --template-title "DashElectrify" \
  --template-instructions "The COP31 35-by-35 electrification pledge, in numbers. Enter the passphrase to open the dashboard." \
  --template-button "Open dashboard" \
  --template-placeholder "Enter passphrase" \
  --template-remember "Remember this device" \
  --template-error "That passphrase is not right. Try again."

# Pages serves the repo root: publish the gated file and its assets there.
cp gated/index.html index.html
rsync -a gated/vendor/ vendor/

echo "--- published ---"
du -h index.html
