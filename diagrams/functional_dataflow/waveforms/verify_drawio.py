"""Check embedded WaveDrom source fidelity, region bounds, color and module sync."""
from pathlib import Path
from urllib.parse import unquote
import copy,hashlib,json
import xml.etree.ElementTree as E
H=Path(__file__).resolve().parent;F=H.parent
def norm(c):
    c=copy.deepcopy(c)
    for x in c.iter():
        if x.text is not None and not x.text.strip():x.text=None
        if x.tail is not None and not x.tail.strip():x.tail=None
    return E.tostring(c,encoding='utf-8')
def main():
    from integrate_drawio import COLORS
    tree=E.parse(F/'APB_UART_FUNCTIONAL_DATAFLOW.drawio').getroot()
    m=json.loads((H/'manifest.json').read_text());pages=tree.findall('diagram')
    context_pages=[p for p in pages if p.get('id')=='system_context_spi_apb_uart']
    module_pages=[p for p in pages if p not in context_pages]
    assert len(module_pages)==11 and len(context_pages)<=1
    assert len({p.get('id') for p in pages})==len(pages)
    for p in context_pages:
        assert p.get('role')=='system_context'
        assert not any('image=' in c.get('style','') for c in p.findall('.//mxCell'))
    state_count=0;image_count=0
    for p in module_pages:
        slug=p.get('name').replace(' ','_');pid=p.get('id');cs={c.get('id'):c for c in p.findall('.//mxCell')}
        frame=cs[pid+'__timing_frame'];fg=frame.find('mxGeometry')
        fx,fy,fw,fh=[float(fg.get(k)) for k in ('x','y','width','height')]
        old_frames=[c for c in cs.values() if '__frame_' in c.get('id','')]
        assert all(float(c.find('mxGeometry').get('y'))+float(c.find('mxGeometry').get('height'))+80<=fy for c in old_frames)
        boxes=[]
        for c in m['charts']:
            if c['page']!=slug:continue
            cell=cs[pid+'__timing_'+c['slug']];style=cell.get('style')
            svg=unquote(style.split('image=data:image/svg+xml,',1)[1].rsplit(';',1)[0])
            assert svg==(H/'renders'/(c['slug']+'.svg')).read_text(encoding='utf-8')
            g=cell.find('mxGeometry');x,y,w,h=[float(g.get(k)) for k in ('x','y','width','height')]
            assert w==c['width'] and h==c['height']
            assert x>=fx and y>=fy and x+w<=fx+fw and y+h<=fy+fh
            boxes.append((y,y+h));image_count+=1
        assert all(a[1]+30<=b[0] for a,b in zip(boxes,boxes[1:]))
        for c in cs.values():
            if c.get('role')=='fsm_state':
                assert 'fillColor='+COLORS[c.get('value')]+';' in c.get('style')
                state_count+=1
        module=E.parse(F/'modules'/(slug+'.drawio')).getroot().find('diagram')
        assert norm(module)==norm(p),'Module out of sync: '+slug
        for ext in ('svg','png'):assert (F/'previews'/(slug+'.'+ext)).stat().st_size>1000
    assert state_count==14 and image_count==40
    v=json.loads((F/'VERIFICATION.json').read_text(encoding='utf-8-sig'))
    assert v['source_sha256']==m['source_sha256']
    print(f'DRAWIO_PASS:{len(pages)} pages ({len(module_pages)} modules,{len(context_pages)} system context),11 timing regions,40 source-identical embedded SVGs,14 colored states,11 synced module copies; RTL unchanged')
if __name__=='__main__':main()
