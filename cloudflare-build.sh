#!/bin/sh
# Construit le site MkDocs de la formation MG918 pour Cloudflare Pages (sortie : ./site à la racine du dépôt)
set -e
cd "$(dirname "$0")"
RACINE="$(pwd)"
D="$(find . -maxdepth 1 -type d -name 'Formation-Conteneurisation*' | head -1)"
if [ -z "$D" ]; then echo "Dossier de la formation introuvable dans $RACINE :"; ls -la; exit 1; fi
echo "Dossier de la formation : $D"
pip install -q mkdocs-material pymdown-extensions
cd "$D"
mkdocs build -d "$RACINE/site"
