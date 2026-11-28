#!/usr/bin/env bash
# Gera index.html (documento HTML completo, servido pelo GitHub Pages) a partir de site/index.html,
# que está no formato de Artifact do Claude (sem <html>/<head>/<body>).
set -euo pipefail
cd "$(dirname "$0")/.."
{
  echo '<!doctype html>'
  echo '<html lang="pt-BR">'
  echo '<head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">'
  echo '<style>:root{color-scheme:light dark}body{margin:0}img{max-width:100%}[hidden]{display:none!important}</style>'
  echo '</head><body>'
  cat site/index.html
  echo '</body></html>'
} > index.html
echo "Gerado: index.html"
