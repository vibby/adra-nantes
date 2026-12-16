#!/usr/bin/env bash
# Construit le site dans dist/ (à envoyer tel quel sur le FTP).
set -euo pipefail
cd "$(dirname "$0")"
rm -rf dist && mkdir dist
cp -r src/. dist/
rm dist/assets/logo-path.svgfrag
node -e '
const fs=require("fs");
const logo=fs.readFileSync("src/assets/logo-path.svgfrag","utf8").trim();
for (const f of ["index.html","404.html"]) {
  const p="dist/"+f; fs.writeFileSync(p, fs.readFileSync(p,"utf8").replace("{{LOGO}}",logo));
}'
npx -y html-minifier-terser@7 --collapse-whitespace --remove-comments --remove-redundant-attributes \
  --remove-script-type-attributes --minify-css true --minify-js true --decode-entities \
  --input-dir dist --output-dir dist --file-ext html
echo "OK :"; du -ab dist | sort -k2 | sed 's#dist/##'
