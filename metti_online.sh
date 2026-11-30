#!/bin/bash
# Mette online per la prima volta la bozza riservata della landing «Ricomincio da Me» (pagina protetta dalla password del team), per Serena.
set -e
cd "$(dirname "$0")"
git init -q -b main 2>/dev/null || true
git config http.postBuffer 524288000
git add -A
git commit -m "Ricomincio da Me: bozza riservata, identica all'anteprima" >/dev/null 2>&1 || true
gh repo create niccolobsoul/bsoul-ricomincio-da-me --public --source=. --remote=origin --push \
  --description "bSoul - Ricomincio da Me, bozza riservata (accesso con password)"
gh api -X POST repos/niccolobsoul/bsoul-ricomincio-da-me/pages \
  -f "source[branch]=main" -f "source[path]=/" --jq '.html_url'
echo
echo "Fatto. Fra due o tre minuti la pagina risponde qui:"
echo "https://niccolobsoul.github.io/bsoul-ricomincio-da-me/"
