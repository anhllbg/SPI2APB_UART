import fs from 'node:fs';
import path from 'node:path';
import {createRequire} from 'node:module';
import {fileURLToPath} from 'node:url';
import {Resvg} from '@resvg/resvg-js';
const require=createRequire(import.meta.url);
const wd=require('wavedrom'),onml=require('onml');
const skins=require('wavedrom/skins/default.js');
const root=path.dirname(fileURLToPath(import.meta.url));
const manifest=JSON.parse(fs.readFileSync(path.join(root,'manifest.json'),'utf8'));
// Native WaveDrom bus digits2..9 use skin classes s7..s14.
const palette={s7:'#FFFFFF',s8:'#DBEAFE',s9:'#FEF3C7',s10:'#EDE9FE',s11:'#DCFCE7',s12:'#FCE7F3',s13:'#FFEDD5',s14:'#FEE2E2'};
fs.mkdirSync(path.join(root,'renders'),{recursive:true});
for(const c of manifest.charts){
  const doc=JSON.parse(fs.readFileSync(path.join(root,'sources',c.slug+'.json'),'utf8'));
  const tree=wd.renderAny(0,doc,skins);
  tree.splice(2,0,['title',{},c.title]);
  tree.splice(3,0,['desc',{},'Measured RTL simulation window. Source values and sample timestamps are in manifest.json.']);
  tree.push(['style',{},Object.entries(palette).map(([k,v])=>`.${k}{fill:${v}!important;}`).join('')+'text,tspan{font-family:Arial,sans-serif!important;fill:#111111!important;}']);
  let svg=onml.stringify(tree);
  // The white background is explicit for faithful PNG and embedded SVG renders.
  svg=svg.replace(/(<svg[^>]*>)/,'$1<rect width="100%" height="100%" fill="white"/>');
  fs.writeFileSync(path.join(root,'renders',c.slug+'.svg'),svg);
  const img=new Resvg(svg,{font:{loadSystemFonts:true,defaultFontFamily:'Arial'}}).render();
  fs.writeFileSync(path.join(root,'renders',c.slug+'.png'),img.asPng());
  c.width=img.width;c.height=img.height;
}
fs.writeFileSync(path.join(root,'manifest.json'),JSON.stringify(manifest,null,2)+'\n');
const index=`<!doctype html><html lang="en"><meta charset="utf-8"><title>APB-UART RTL timing</title><style>body{font:16px Arial;margin:28px;color:#111}figure{margin:24px 0;border:1px solid #bbb;padding:16px;overflow:auto}img{max-width:none}nav a{margin-right:16px}</style><h1>APB-UART RTL timing</h1><p>Measured Icarus RTL traces. Blue: idle; amber: wait/setup; violet: start/sample; green: data/transfer; pink: parity; orange: stop; red: reset/error.</p>${manifest.charts.map(c=>`<figure id="${c.slug}"><figcaption>${c.page}: ${c.title} — <a href="sources/${c.slug}.json">WaveDrom code</a> · <a href="renders/${c.slug}.svg">SVG</a></figcaption><img src="renders/${c.slug}.svg" alt="${c.title}" width="${c.width}" height="${c.height}"></figure>`).join('')}</html>`;
fs.writeFileSync(path.join(root,'index.html'),index);
console.log(`RENDER_PASS: ${manifest.charts.length} WaveDrom SVG/PNG pairs`);
