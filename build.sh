#!/usr/bin/env bash
# Construit le site dans dist/ (à envoyer tel quel sur le FTP).
# Les pages HTML de src/ peuvent inclure les blocs communs de src/_inc/ avec {{INC nom}}.
set -euo pipefail
cd "$(dirname "$0")"
rm -rf dist && mkdir dist
cp -r src/. dist/
rm -rf dist/_inc dist/assets/logo-path.svgfrag
node -e '
const fs=require("fs"),path=require("path");
const logo=fs.readFileSync("src/assets/logo-path.svgfrag","utf8").trim();
const inc=n=>fs.readFileSync("src/_inc/"+n,"utf8").trim();
const walk=d=>fs.readdirSync(d,{withFileTypes:true}).flatMap(e=>e.isDirectory()?walk(path.join(d,e.name)):[path.join(d,e.name)]);
for (const p of walk("dist").filter(f=>f.endsWith(".html"))) {
  let s=fs.readFileSync(p,"utf8");
  for (let i=0;i<3;i++) s=s.replace(/\{\{INC ([\w.-]+)\}\}/g,(_,n)=>inc(n));
  s=s.replace("{{LOGO}}",logo);
  if (/\{\{/.test(s)) throw new Error("Marqueur non remplacé dans "+p);
  fs.writeFileSync(p,s);
}'
npx -y html-minifier-terser@7 --collapse-whitespace --remove-comments --remove-redundant-attributes \
  --remove-script-type-attributes --minify-css true --minify-js true --decode-entities \
  --input-dir dist --output-dir dist --file-ext html
echo "OK :"; find dist -name '*.html' -exec du -b {} + | sed 's#dist/##'
