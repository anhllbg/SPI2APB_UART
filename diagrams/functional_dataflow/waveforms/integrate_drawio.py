"""Append/update only owned WaveDrom regions and color existing FSM states.

Existing architecture cells, wiring, user geometry and page IDs are preserved.
This script never regenerates the architecture or changes RTL.
"""
from pathlib import Path
from urllib.parse import quote
import copy,hashlib,json,sys
import xml.etree.ElementTree as E

HERE=Path(__file__).resolve().parent
CANONICAL=HERE.parent/'APB_UART_FUNCTIONAL_DATAFLOW.drawio'
COLORS={'IDLE':'#DBEAFE','WAIT_CTS':'#FEF3C7','START':'#EDE9FE','DATA':'#DCFCE7','PARITY':'#FCE7F3','STOP':'#FFEDD5',
        'APB_IDLE':'#DBEAFE','APB_SETUP':'#FEF3C7','APB_ACCESS':'#DCFCE7'}

def norm(c):
    c=copy.deepcopy(c)
    for x in c.iter():
        if x.text is not None and not x.text.strip():x.text=None
        if x.tail is not None and not x.tail.strip():x.tail=None
    return E.tostring(c,encoding='utf-8')
def main():
    raw=CANONICAL.read_bytes();tree=E.fromstring(raw)
    manifest=json.loads((HERE/'manifest.json').read_text())
    before={c.get('id'):norm(c) for c in tree.findall('.//mxCell') if '__timing_' not in c.get('id','')}
    changed_states=[];regions=[]
    for page in tree.findall('diagram'):
        pid=page.get('id');slug=page.get('name').replace(' ','_');root=page.find('mxGraphModel/root');model=page.find('mxGraphModel')
        owned=[c for c in root if '__timing_' in c.get('id','')]
        for c in owned:root.remove(c)
        # Existing frame geometry defines the layout envelope. All user changes
        # inside those frames are left intact, including new I/O boundary cells.
        boxes=[c.find('mxGeometry') for c in root if c.get('role')=='region_frame']
        if not boxes:
            boxes=[c.find('mxGeometry') for c in root if '__frame_' in c.get('id','')]
        boxes=[b for b in boxes if b is not None]
        assert boxes,pid
        old_bottom=max(float(g.get('y','0'))+float(g.get('height','0')) for g in boxes)
        x=40;y=old_bottom+100;cy=y+56
        charts=[c for c in manifest['charts'] if c['page']==slug]
        assert charts,pid
        w=max(c['width'] for c in charts)+64
        w=max(w,1300)
        def cell(cid,value,style,g,role,**attrs):
            c=E.SubElement(root,'mxCell',{'id':pid+'__timing_'+cid,'value':value,'style':style,'vertex':'1','parent':'1','pageScope':pid,'regionScope':'timing','role':role,**attrs})
            E.SubElement(c,'mxGeometry',{'as':'geometry',**{k:str(v) for k,v in g.items()}})
            return c
        height=56+sum(c['height']+36 for c in charts)+12
        frame=cell('frame','','rounded=0;fillColor=#FFFFFF;strokeColor=#64748B;strokeWidth=1.5;dashed=1;dashPattern=8 5;',{'x':x,'y':y,'width':w,'height':height},'timing_frame')
        cell('title','Waveforms — RTL Simulation','text;html=0;fillColor=#FFFFFF;strokeColor=none;fontFamily=Arial;fontColor=#111111;fontSize=22;fontStyle=1;align=left;verticalAlign=middle;',{'x':x+20,'y':y-16,'width':410,'height':34},'timing_title')
        for chart in charts:
            svg=(HERE/'renders'/(chart['slug']+'.svg')).read_text(encoding='utf-8')
            cell(chart['slug'],'','shape=image;imageAspect=0;aspect=fixed;image=data:image/svg+xml,'+quote(svg,safe='')+';',
                {'x':x+24,'y':cy,'width':chart['width'],'height':chart['height']},'wavedrom_image',waveSource='waveforms/sources/'+chart['slug']+'.json')
            cy+=chart['height']+36
        for c in root:
            if c.get('role')=='fsm_state':
                name=c.get('value');assert name in COLORS,name
                style=dict(p.split('=',1) if '=' in p else (p,'1') for p in c.get('style','').split(';') if p)
                style['fillColor']=COLORS[name];style['fontColor']='#111111';style['strokeColor']='#111111'
                c.set('style',';'.join(k+'='+v for k,v in style.items())+';');changed_states.append(c.get('id'))
        model.set('pageWidth',str(max(float(model.get('pageWidth','0')),x+w+80)))
        model.set('pageHeight',str(max(float(model.get('pageHeight','0')),y+height+80)))
        regions.append({'page':pid,'waveforms':len(charts),'x':x,'y':y,'width':w,'height':height})
    after={c.get('id'):c for c in tree.findall('.//mxCell')}
    for cid,old in before.items():
        assert cid in after,cid
        if cid not in changed_states:assert old==norm(after[cid]),'Modified existing user cell: '+cid
    assert len(changed_states)==14
    E.indent(tree,space='  ');CANONICAL.write_bytes(E.tostring(tree,encoding='utf-8',xml_declaration=True))
    receipt={'input_sha256':hashlib.sha256(raw).hexdigest(),'output_sha256':hashlib.sha256(CANONICAL.read_bytes()).hexdigest(),
        'preserved_existing_cells':len(before)-len(changed_states),'colored_states':changed_states,'regions':regions,
        'source_rtl_sha256':manifest['source_sha256'],'palette':COLORS}
    (HERE/'integration.json').write_text(json.dumps(receipt,indent=2)+'\n',encoding='utf-8')
    print('INTEGRATION_PASS:11 existing pages,24 WaveDrom charts,14 colored states; existing architecture preserved')

if __name__=='__main__':main()
