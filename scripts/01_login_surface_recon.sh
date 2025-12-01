#!/bin/bash
# Capture the auth page, spot exposed assets, and list issued cookies.
set -euo pipefail

TARGET_URL="https://***************.scsa.ge"   # Adjust if the auth path differs.
OUT_DIR="artifacts/auth-surface"

mkdir -p "$OUT_DIR"

echo "[1/3] Fetching authorization page..."
curl -sk "$TARGET_URL" -D "$OUT_DIR/headers.txt" -o "$OUT_DIR/auth_page.html"

echo "[2/3] Searching for exposed library versions or auth scripts..."
grep -Ei "jquery|auth\\.js" "$OUT_DIR/auth_page.html" || true

echo "[3/3] Checking response cookies..."
grep -i "set-cookie" "$OUT_DIR/headers.txt" || true

echo "Artifacts captured in: $OUT_DIR"
