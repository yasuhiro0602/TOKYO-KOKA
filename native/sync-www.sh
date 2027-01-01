#!/usr/bin/env bash
# Refresh native/www/ from the Tokyo Koka web build.
# Full asset set (verified against production in INVENTORY.md §1):
#   index.html / courses-light.js / courses-rich-1.js / categories.js /
#   plan-meta.js / icons/icon-180,192,512.png / splash.jpg
# Excluded on purpose: sw.js and manifest.webmanifest only
# (not used inside Capacitor).
#
# Two source layouts are supported, checked in this order:
#   A) Repo layout (CI / packaged repo): web files live at the repo root
#      (index.html, courses-*.js, categories.js, plan-meta.js, icons/, splash.jpg)
#   B) Stage layout (this workspace): work/ + prod-snapshot-20261231/ + prod-assets/
set -euo pipefail

NATIVE_DIR="$(cd "$(dirname "$0")" && pwd)"
APP_DIR="$(cd "$NATIVE_DIR/.." && pwd)"          # repo root in CI / project root here
WWW_DIR="$NATIVE_DIR/www"

mkdir -p "$WWW_DIR/icons"

if [ -f "$APP_DIR/index.html" ] && [ -f "$APP_DIR/courses-light.js" ]; then
  # --- Layout A: repo root ---
  SRC_WEB="$APP_DIR"; SRC_DATA="$APP_DIR"; SRC_ASSETS="$APP_DIR"
  cp "$SRC_WEB/index.html"         "$WWW_DIR/index.html"
  cp "$SRC_WEB/plan-meta.js"       "$WWW_DIR/plan-meta.js"
  cp "$SRC_DATA/courses-light.js"  "$WWW_DIR/courses-light.js"
  cp "$SRC_DATA/courses-rich-1.js" "$WWW_DIR/courses-rich-1.js"
  cp "$SRC_DATA/categories.js"     "$WWW_DIR/categories.js"
  cp "$SRC_ASSETS/icons/icon-180.png" "$WWW_DIR/icons/icon-180.png"
  cp "$SRC_ASSETS/icons/icon-192.png" "$WWW_DIR/icons/icon-192.png"
  cp "$SRC_ASSETS/icons/icon-512.png" "$WWW_DIR/icons/icon-512.png"
  cp "$SRC_ASSETS/splash.jpg"      "$WWW_DIR/splash.jpg"
else
  # --- Layout B: stage workspace ---
  WORK_DIR="$APP_DIR/work"                       # stage-2 working copy (backend-ported index)
  SNAP_DIR="$APP_DIR/prod-snapshot-20261231"     # production data files
  ASSET_DIR="$APP_DIR/prod-assets"               # icons + splash (production artwork)
  cp "$WORK_DIR/index.html"        "$WWW_DIR/index.html"
  cp "$WORK_DIR/plan-meta.js"      "$WWW_DIR/plan-meta.js"
  cp "$SNAP_DIR/courses-light.js"  "$WWW_DIR/courses-light.js"
  cp "$SNAP_DIR/courses-rich-1.js" "$WWW_DIR/courses-rich-1.js"
  cp "$SNAP_DIR/categories.js"     "$WWW_DIR/categories.js"
  cp "$ASSET_DIR/icons/icon-180.png" "$WWW_DIR/icons/icon-180.png"
  cp "$ASSET_DIR/icons/icon-192.png" "$WWW_DIR/icons/icon-192.png"
  cp "$ASSET_DIR/icons/icon-512.png" "$WWW_DIR/icons/icon-512.png"
  cp "$ASSET_DIR/splash.jpg"       "$WWW_DIR/splash.jpg"
fi

echo "www/ refreshed:"
ls -la "$WWW_DIR" "$WWW_DIR/icons"
md5sum "$WWW_DIR/index.html"
