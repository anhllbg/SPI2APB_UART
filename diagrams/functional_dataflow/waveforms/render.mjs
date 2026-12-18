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
// Style the native WaveDrom geometry for the EDABK timing diagrams.
// Numeric colour codes refer to WaveDrom bus cells, never a whole column.
const palette=['#FFFFFF','#B8DEFF','#FFF9AA','#FFDCB3','#C0F3EF','#DFF4BB','#DAD4FA','#FFC7C7'];
const ink='#151515', blue='#0045C5';
const arial=path.join(process.env.WINDIR||'C:/Windows','Fonts','arial.ttf');
const font={loadSystemFonts:!fs.existsSync(arial),fontFiles:fs.existsSync(arial)?[arial]:[],defaultFontFamily:'Arial',sansSerifFamily:'Arial'};
const layout=process.argv[2] ? JSON.parse(fs.readFileSync(process.argv[2],'utf8')) : {};
const slideDir=process.argv[2] ? path.dirname(process.argv[2]) : null;
function find(node,id) {
  if (!Array.isArray(node)) return;
  if (node[1]?.id===id) return node;
  for(const child of node){const hit=find(child,id);if(hit)return hit;}
}
// Width in ems for ASCII identifiers in regular Arial.
const advances=[0.278, 0.278, 0.355, 0.556, 0.556, 0.889, 0.667, 0.191, 0.333, 0.333, 0.389, 0.584, 0.278, 0.333, 0.278, 0.278, 0.556, 0.556, 0.556, 0.556, 0.556, 0.556, 0.556, 0.556, 0.556, 0.556, 0.278, 0.278, 0.584, 0.584, 0.584, 0.556, 1.015, 0.667, 0.667, 0.722, 0.722, 0.667, 0.611, 0.778, 0.722, 0.278, 0.5, 0.667, 0.556, 0.833, 0.722, 0.778, 0.667, 0.778, 0.722, 0.667, 0.611, 0.722, 0.667, 0.944, 0.667, 0.667, 0.611, 0.278, 0.278, 0.278, 0.469, 0.556, 0.333, 0.556, 0.556, 0.5, 0.556, 0.556, 0.278, 0.556, 0.556, 0.222, 0.222, 0.5, 0.222, 0.833, 0.556, 0.556, 0.556, 0.556, 0.333, 0.5, 0.278, 0.556, 0.5, 0.722, 0.5, 0.5, 0.5, 0.334, 0.26, 0.334, 0.584];
const em=s=>Array.from(s,ch=>advances[ch.charCodeAt(0)-32]??0.7).reduce((a,b)=>a+b,0);
function text(s,x,y,size,anchor='middle',color=ink) {
  return ['text',{x,y,'font-size':size,'font-family':'Arial, sans-serif','font-weight':'normal',
    'text-anchor':anchor,fill:color,stroke:'none'},s];
}
// At most one pclk period per marked binary event. Bus fills come from WaveJSON.
function pulse(key,name,values,i) {
  const up=values[i]===1&&values[i-1]===0, down=values[i]===0&&values[i-1]===1;
  if(key==='capture'&&name==='dout'&&(up||down))return 3;
  if(key==='reset'&&name==='reset_pending'&&down)return 3;
  if(key==='ready'&&name==='rts_n'&&down)return 6;
  if(key==='release'&&name==='rts_n'&&down)return 6;
  if(key==='unity'&&name==='tick'&&i===4&&values[i])return 6;
  if(!up)return;
  if(['overrun','apb_error','pslverr','parity_err','frame_err','rx_parity_bad','soft_reset'].includes(name)){
    if(name==='pslverr'&&key==='read')return;
    return 9;
  }
  if(['status','apb_status'].includes(key)&&name==='spi_miso')return 9;
  if((key==='abort'||key==='reject')&&name.startsWith('write_'))return 9;
  if(name==='tick'&&key==='fraction')return 6;
  if(name==='irq'&&['sources','mask'].includes(key))return 3;
  if(name==='rx_sample'&&['false','reject','start'].includes(key))return 4;
  if(name==='rx_complete'&&['errors','stop2','receive'].includes(key))return;
  if(name==='start_tx'||name==='read_rx'||name==='write_cfg'||name==='rx_complete')return 6;
  if(key==='launch'&&name==='penable')return 6;
  if(name==='tx_second_stop'&&key==='frame')return 5;
}
function draw(c,source,box) {
  const doc=structuredClone(source);
  // EVENT is simulation metadata. Show only real nets on the figure.
  if(doc.signal.pop().name!=='EVENT')throw Error(c.slug);
  const rows=doc.signal, count=c.sample_times_ns.length, key=c.slug.split('__')[1];
  const tree=wd.renderAny(0,doc,skins);
  const unit=40*doc.config.hscale, clocked=c.stride_ns===5;
  const width=box?box[2]*3:Math.max(900,Math.min(2180,Math.round(220+count*unit)));
  const height=box?box[3]*3:44+rows.length*38;
  const pitch=height/(rows.length+1.05),amp=pitch*.632;
  const labelSize=box?Math.min(40,pitch*.685,width*.026):20;
  const gap=Math.max(11,labelSize*.55);
  const left=Math.ceil(Math.max(...rows.map(row=>em(row.name)))*labelSize+gap+5);
  const right=width-Math.max(18,labelSize*1.1);
  const dx=(right-left)/count,sx=dx/unit,sy=amp/20,top=pitch*.90;
  const axisSize=Math.min(labelSize*.78,dx*1.50);
  const result=['svg',{...tree[1],width,height,viewBox:'0 0 '+width+' '+height},
    ['title',{},c.title],['desc',{},'RTL simulation. Times are relative to the first displayed sample.'],
    ['style',{},'.s1,.s2,.s3{fill:none;stroke:'+ink+';stroke-linejoin:round;stroke-linecap:round;stroke-width:'+
      (Math.max(1.15,Math.min(1.95,pitch*.042))/sy).toFixed(3)+'}'+palette.map((col,i)=>'.s'+(7+i)+'{fill:'+col+';stroke:none}').join('')],
    tree[3]];
  if(!box)result.push(['rect',{width,height,fill:'#fff'}]);
  const grid=['g',{id:'time_grid',stroke:'#B7BEC9','stroke-width':Math.max(.7,pitch*.019),'stroke-dasharray':'2 4'}];
  const gridStep=clocked?2:1;
  const zeroEdge=clocked?(Object.values(c.values)[0][0]===1?0:1):0;
  for(let i=zeroEdge;i<=count;i+=gridStep){
    const x=left+dx*i;
    grid.push(['line',{x1:x,x2:x,y1:top,y2:top+pitch*rows.length}]);
  }
  result.push(grid);
  const every=clocked?4:(count>16?4:2);
  for(let i=0;i<=count;i+=every){
    const tick=i?String(i*c.stride_ns):'0 ns';
    const x=Math.min(width-4-em(tick)*axisSize/2,left+dx*i);
    result.push(text(tick,x,pitch*.61,axisSize,'middle','#596579'));
  }
  const values=Object.values(c.values);
  rows.forEach((row,r)=>{
    const rowNode=find(tree,'wavelane_draw_'+r+'_0');
    const y=top+pitch*(r+.5),raw=row.name.split(' ')[0];
    const group=['g',{id:'signal_'+r},text(row.name,left-gap,y+.34*labelSize,labelSize,'end',blue)];
    const v=values[r];
    if(!row.data)for(let i=1;i<count;i++){
      const color=pulse(key,raw,v,i);if(!color)continue;
      let len=1;while(len<gridStep && i+len<count && v[i+len]===v[i])len++;
      const start=left+dx*i;
      const end=start+dx*len;
      const h=y-amp/2,l=y+amp/2;
      // Only the active part of this signal's cell is filled, inside its slopes.
      const a=v[i]===1?h:l,b=v[i]===1?l:h;
      const rise=1;
      const fall=i+len<count&&v[i+len]!==v[i]?1:0;
      group.push(['path',{'data-cell':raw+'@'+i,fill:palette[color-2],
        d:'M'+(start+3*sx*rise)+' '+b+' L'+(start+9*sx*rise)+' '+a+' H'+(end+3*sx*fall)+' L'+(end+9*sx*fall)+' '+b+' Z'}]);
    }
    const geometry=rowNode.slice(2).filter(n=>n[0]==='use');
    if(geometry.length*20!==count*unit)throw Error('time scale '+c.slug+' / '+raw);
    group.push(['g',{transform:'translate('+left+','+(y-amp/2)+') scale('+sx+','+sy+')'},...geometry]);
    if(row.data){
      const cells=Array.from(row.wave.matchAll(/[2-9=]\.*/g));
      if(cells.length!==row.data.length)throw Error('bus labels '+c.slug);
      cells.forEach((m,j)=>{
        const value=String(row.data[j]),end=m.index+m[0].length;
        const a=left+dx*m.index+(m.index?9*sx:0),b=left+dx*end+(end<count?3*sx:0);
        const fs=Math.min(labelSize*.96,pitch*.549,(b-a-4)/em(value));
        const size=Math.min(pitch*.549,labelSize*.96,fs*1.12);
        const label=text(value,0,0,size);
        label[1].transform='translate('+((a+b)/2)+','+(y+size*.34)+') scale('+(fs/size)+',1)';
        group.push(label);
      });
    }
    result.push(group);
  });
  return onml.stringify(result);
}
fs.mkdirSync(path.join(root,'renders'),{recursive:true});
for(const c of manifest.charts){
  const doc=JSON.parse(fs.readFileSync(path.join(root,'sources',c.slug+'.json'),'utf8'));
  const svg=draw(c,doc);
  fs.writeFileSync(path.join(root,'renders',c.slug+'.svg'),svg);
  const img=new Resvg(svg,{font}).render();
  fs.writeFileSync(path.join(root,'renders',c.slug+'.png'),img.asPng());
  c.width=img.width;c.height=img.height;
  if(layout[c.slug]){
    const v=draw(c,doc,layout[c.slug]);
    // Convert the regular Arial glyphs to curves for consistent Office display.
    const out=new Resvg(v,{font}).toString();
    if(out.includes('<text')||out.includes('<image'))throw Error(c.slug);
    fs.writeFileSync(path.join(slideDir,c.slug+'.svg'),out);
    fs.writeFileSync(path.join(slideDir,c.slug+'.check.svg'),v);
  }
}


fs.writeFileSync(path.join(root,'manifest.json'),JSON.stringify(manifest,null,2)+'\n');
const index=`<!doctype html><html lang="en"><meta charset="utf-8"><title>APB-UART RTL timing</title><style>body{font:16px Arial;margin:28px;color:#111}figure{margin:24px 0;border:1px solid #bbb;padding:16px;overflow:auto}img{max-width:none}nav a{margin-right:16px}</style><h1>APB-UART RTL timing</h1><p>Icarus RTL simulation. Each plot uses a relative time axis in ns. Selected cells mark control phases, data capture and errors.</p>${manifest.charts.map(c=>`<figure id="${c.slug}"><figcaption>${c.page}: ${c.title} — <a href="sources/${c.slug}.json">WaveDrom code</a> · <a href="renders/${c.slug}.svg">SVG</a></figcaption><img src="renders/${c.slug}.svg" alt="${c.title}" width="${c.width}" height="${c.height}"></figure>`).join('')}</html>`;
fs.writeFileSync(path.join(root,'index.html'),index);
console.log(`RENDER_PASS: ${manifest.charts.length} WaveDrom SVG/PNG pairs`);
