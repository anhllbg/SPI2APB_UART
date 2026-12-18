"""Convert selected, uniformly sampled RTL VCD windows into editable WaveJSON.

Run the Icarus testbench first. No expected signal values are invented here:
every displayed value comes from the VCD at an explicitly recorded timestamp.
"""
from pathlib import Path
import bisect,hashlib,json,re

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
BUILD=HERE/'.build'
STATES={0:'IDLE',1:'WAIT_CTS',2:'START',3:'DATA',4:'PARITY',5:'STOP'}
# Use native WaveDrom bus fills for selected cells. All other cells stay white.
def bus_fill(key,label,value,initial):
    if label=='bus_state':
        return {1:'4',2:'5'}.get(value,'2')
    if label in ('rx_state','tx_state'):
        if key in ('frame','serial'):return {2:'4',4:'5',5:'5'}.get(value,'2')
        if key in ('reject','false','abort','start'):return '4' if value==2 else '2'
        if key in ('launch','send'):return {1:'4',2:'5'}.get(value,'2')
        return '2'
    if label=='tx_phase' and value==15:return '5'
    if label=='rx_phase' and value==7:return '4'
    if key=='miso' and label=='response_index' and value in (31,0):return '5'
    if label=='bit_count' and (key,value) in {('status',54),('apb_status',55)}:return '4'
    if key=='receive' and label=='prdata' and value==0x3C:return '3'
    if key=='fraction' and label=='baud_sum' and value==16 and not initial:return '5'
    if not initial and value and label in ('rx_data','rx_shift','cfg','tx_data','response','prdata'):
        if label=='rx_shift' and key=='receive':return '2'
        if label=='prdata' and key=='receive':return '2'
        return '6'
    if label=='pwdata' and not initial and key in ('load','write','send'):return '6'
    if label=='ier' and key=='sources' and value==6:return '4'
    return '2'
APB={0:'APB_IDLE',1:'APB_SETUP',2:'APB_ACCESS'}

class Trace:
    def __init__(self,path):
        self.names={};self.history={};stack=[];time=0;header=True
        for line in path.read_text().splitlines():
            a=line.split()
            if not a:continue
            if header:
                if a[0]=='$scope':stack.append(a[2])
                elif a[0]=='$upscope':stack.pop()
                elif a[0]=='$var':
                    self.names['.'.join(stack+[a[4]])]=(a[3],int(a[2]));self.history.setdefault(a[3],[])
                elif a[0]=='$enddefinitions':header=False
            elif line[0]=='#':time=int(line[1:])
            elif line[0] in 'bB':
                bits,code=a[0][1:],a[1];self.history[code].append((time,None if re.search('[xz]',bits,re.I) else int(bits,2)))
            elif line[0] in '01xzXZ':
                code=line[1:];self.history[code].append((time,int(line[0]) if line[0] in '01' else None))
        self.times={k:[x[0] for x in v] for k,v in self.history.items()}
    def value(self,name,ns):
        code,_=self.names[name];i=bisect.bisect_right(self.times[code],round(ns*1000))-1
        return self.history[code][i][1] if i>=0 else None
    def changes(self,name):return [(t/1000,v) for t,v in self.history[self.names[name][0]]]

def main():
    log=(BUILD/'simulation.log').read_text()
    assert 'TIMING_SCENARIOS_PASS' in log and 'FATAL' not in log
    marks={n:int(t) for n,t in re.findall(r'MARK (\w+) (\d+)',log)}
    tr=Trace(BUILD/'timing.vcd');charts=[]
    def lane(name,path=None,kind=None):return (name,path or 'tb.'+name,kind)
    def unit(n,signals):
        return [lane('pclk','tb.clk')]+[lane(s,'tb.'+n+'.'+s,kind) for s,kind in signals]
    def chart(page,key,title,start,cycles,signals,event=None,stride=5):
        # Samples are taken2ns after clock transitions. Drivers change1ns after
        # falling edges; NBA/comb results are settled before the sample point.
        start=int(start)//5*5+2
        times=list(range(start,start+int(cycles*10),stride))
        sig=[];sampled={}
        for label,path,kind in signals:
            width=tr.names[path][1];values=[tr.value(path,t) for t in times]
            wave='';data=[];previous=object()
            for v in values:
                if v==previous:wave+='.';continue
                previous=v
                if v is None:wave+='x'
                elif kind in ('uart','apb'):
                    wave+=bus_fill(key,label,v,not wave)
                    data.append((STATES if kind=='uart' else APB).get(v,str(v)))
                elif width==1:wave+=str(v)
                else:
                    color=bus_fill(key,label,v,not wave)
                    wave+=color;data.append(str(v) if kind=='dec' else format(v,'X'))
            row={'name':label+(f' [{width-1}:0]' if width>1 else ''),'wave':wave}
            if data:row['data']=data
            sig.append(row);sampled[path]=values
        if event:
            wave='';data=[];previous=None
            for t in times:
                tag=event(lambda path:tr.value('tb.'+path,t)) or ('2','-')
                if tag==previous:wave+='.'
                else:wave+=tag[0];data.append(tag[1]);previous=tag
            sig.append({'name':'EVENT','wave':wave,'data':data})
        scale_note=f'{stride} ns/div | pclk=10 ns | RTL simulation'
        if stride==80:scale_note='80 ns/div | one sample per SPI bit | RTL simulation'
        if stride==160:scale_note='160 ns/div =16 ticks/bit | tick=1 | RTL simulation'
        wide=stride==160 or any(kind=='apb' for _,_,kind in signals)
        doc={'signal':sig,'head':{'text':title,'tick':0,'every':4},
             'foot':{'text':scale_note},'config':{'hscale':2 if wide else 1}}
        return doc,times,sampled
    def add(page,key,title,start,cycles,signals,event=None,stride=5):
        doc,times,sampled=chart(page,key,title,start,cycles,signals,event,stride)
        p=HERE/'sources'/f'{page}__{key}.json';p.parent.mkdir(exist_ok=True)
        p.write_text(json.dumps(doc,indent=2)+'\n',encoding='utf-8')
        charts.append({'page':page,'slug':p.stem,'title':title,'sample_times_ns':times,'values':sampled,'stride_ns':stride})
    def evreset(v):return ('9','RST') if not v('rst') else ('4','HOLD') if v('u_rts.reset_pending') else ('6','READY')
    add('11_sync_2ff','capture','Two-stage synchronization',marks['sync']-20,10,
        unit('u_sync',[('presetn',None),('din',None),('meta',None),('dout',None)]),
        lambda v:('6','Q2') if v('u_sync.dout')==v('din') else ('4','WAIT'))
    add('10_rts_ctrl','ready','Active-low receive readiness',marks['rts']-20,12,
        unit('u_rts',[('presetn',None),('reset_pending',None),('reset_hold',None),('rx_dis',None),('rx_done',None),('rts_n',None)]),
        lambda v:('4','BUSY') if v('u_rts.rts_n') else ('6','READY'))
    add('10_rts_ctrl','reset','Reset recovery',0,7,
        unit('u_rts',[('presetn',None),('reset_pending',None),('rts_n',None)]),evreset)
    add('09_irq_ctrl','mask','Registered IRQ and soft reset',marks['irq']-10,11,
        unit('u_irq',[(s,None) for s in ['soft_reset','ier','tx_done','frame_err','irq']]),
        lambda v:('9','SRST') if v('i_soft') else ('6','IRQ') if v('u_irq.irq') else None)
    add('06_baud_timing','fraction','Fractional baud: BAUD=0x8003',marks['baud']-10,19,
        unit('u_baud',[(s,'dec' if s not in ('baud',) else None) for s in ['presetn','soft_reset','write_baud','baud','baud_count','baud_acc','baud_sum','baud_limit','tick']]),
        lambda v:('5','WR') if v('b_write') else ('9','CLR') if v('b_soft') else ('6','TICK') if v('u_baud.tick') else None)
    add('05_apb_regs','write','APB CFG write',marks['regs_write']-10,5,
        unit('u_regs',[(s,None) for s in ['psel','penable','pwrite','paddr','pstrb','pwdata','pready','pslverr','write_cfg','cfg']]),
        lambda v:('6','WR') if v('u_regs.write_cfg') else ('4','SETUP') if v('r_sel') and not v('r_enable') else None)
    add('05_apb_regs','receive','Overrun and simultaneous RXDATA read/receive',marks['regs_receive']-10,9,
        unit('u_regs',[(s,None) for s in ['psel','penable','rx_complete','rx_shift','prdata','read_rx','rx_data','rx_done','overrun']]),
        lambda v:('6','RD+RX') if v('u_regs.read_rx') and v('r_complete') else ('9','OVR') if v('u_regs.overrun') else ('5','RX') if v('r_complete') else None)
    add('05_apb_regs','reset','Soft reset and reset_hold',marks['regs_soft']-10,5,
        unit('u_regs',[(s,None) for s in ['psel','penable','paddr','pstrb','pwdata','soft_reset','reset_hold','cfg','rx_done']]),
        lambda v:('9','SRST') if v('u_regs.soft_reset') else ('4','HOLD') if v('u_regs.reset_hold') else None)
    for page,n in [('02_apb_uart','u_wrap'),('03_apb_uart_core','u_core')]:
        sig=unit(n,[(s,None) for s in ['psel','penable','pwrite','paddr','pwdata','pready','cts_n','tx','rts_n','irq']])
        core='u_wrap.core' if n=='u_wrap' else n
        if n=='u_core':sig += [lane('cts_sync','tb.'+core+'.cts_sync'),lane('start_tx','tb.'+core+'.start_tx'),lane('tx_state','tb.'+core+'.u_uart_tx.tx_state','uart')]
        add(page,'launch','APB start command and synchronized CTS',marks['core_start']-10,12,sig,
            lambda v:('6','START') if v('u_core.u_uart_tx.tx_state')==2 else ('4','CTS') if v('u_core.u_uart_tx.tx_state')==1 else None)
    add('07_uart_tx','launch','TX request, CTS wait and START',marks['tx_launch']-10,8,
        unit('u_tx',[(s,'uart' if s=='tx_state' else 'dec' if s=='tx_phase' else None) for s in ['start_tx','cts_sync','tick','tx_state','tx_phase','tx','tx_done']]),
        lambda v:('4','CTS') if v('u_tx.tx_state')==1 else ('5','START') if v('u_tx.tx_state')==2 else None)
    add('07_uart_tx','boundary','One bit =16 ticks; phase15 boundary',marks['tx_boundary']-20,8,
        unit('u_tx',[(s,'uart' if s=='tx_state' else 'dec' if s in ('tx_phase','tx_idx') else None) for s in ['tick','tx_phase','tx_idx','tx_state','tx_parity','tx']]),
        lambda v:('5','P15') if v('u_tx.tx_phase')==15 else ('6','DATA') if v('u_tx.tx_state')==3 else None)
    # Exact bit boundaries of this stimulus: tick=1, hence160ns per serial bit.
    add('07_uart_tx','frame','TX A5,8 data bits,even parity,2 stop bits',marks['tx_frame']-5,208,
        [lane(s,'tb.u_tx.'+s,'uart' if s=='tx_state' else 'dec' if s=='tx_idx' else None) for s in ['tx_data','cfg','tx_state','tx_idx','tx_second_stop','tx_parity','tx','tx_done']],
        lambda v:('8','STOP2') if v('u_tx.tx_second_stop') and v('u_tx.tx_state')==5 else None,stride=160)
    add('08_uart_rx','false','False START rejected at phase7',marks['rx_false']-10,13,
        unit('u_rx',[(s,'uart' if s=='rx_state' else 'dec' if s=='rx_phase' else None) for s in ['rx_sync','rx_prev','tick','rx_phase','rx_sample','rx_state','rx_busy']]),
        lambda v:('5','SMP') if v('u_rx.rx_sample') else None)
    add('08_uart_rx','start','Valid START sampled at phase7',marks['rx_frame']-10,17,
        unit('u_rx',[(s,'uart' if s=='rx_state' else 'dec' if s=='rx_phase' else None) for s in ['rx_sync','rx_prev','rx_phase','rx_sample','rx_state','rx_busy']]),
        lambda v:('5','SMP') if v('u_rx.rx_sample') else None)
    for key,title,signal,target in [('data','DATA sample','u_rx.rx_idx',1),('parity','PARITY sample','u_rx.rx_state',5),('complete','Final STOP sample and completion','u_rx.rx_complete',1)]:
        changes=[t for t,value in tr.changes('tb.'+signal) if marks['rx_frame']<t<marks['rx_end'] and value==target]
        if key=='parity':changes=[t for t in changes if tr.value('tb.u_rx.rx_state',t-.001)==4]
        assert changes,(key,signal)
        t=changes[0]
        add('08_uart_rx',key,title,t-30,8,
            unit('u_rx',[(s,'uart' if s=='rx_state' else 'dec' if s in ('rx_phase','rx_idx') else None) for s in ['rx_sync','rx_phase','rx_idx','rx_sample','rx_state','rx_shift','rx_parity_bad','rx_second_stop','rx_complete']]),
            lambda v:('6','DONE') if v('u_rx.rx_complete') else ('5','SMP') if v('u_rx.rx_sample') else None)
    add('08_uart_rx','abort','Configuration write aborts without tick',marks['rx_abort']-10,7,
        unit('u_rx',[(s,'uart' if s=='rx_state' else None) for s in ['tick','rx_sync','write_cfg','write_baud','rx_state','rx_prev']]),
        lambda v:('9','ABRT') if v('write_cfg') else None)
    def spi_event(v):
        if v('u_spi.cmd_error'):
            return ('9','CMD') if v('u_spi.spi_miso') else None
        if v('u_spi.apb_error'):return ('9','ERR')
        if v('u_spi.penable'):
            if not v('u_spi.pready'):return ('4','WAIT')
            return ('9','ERR') if v('u_spi.pslverr') else ('6','OK')
        if v('u_spi.psel'):return ('4','SETUP')
    for key,title,mark in [('read','SPI command7 and APB wait/complete','spi_read_cmd7'),('write','SPI data47 and APB write launch','spi_write_data47'),('status','SPI error status54/55 and frame limit56','spi_error_status54')]:
        sig=unit('u_spi',[(s,'apb' if s=='bus_state' else 'dec' if s in ('bit_count','response_index') else None) for s in ['spi_sclk','bit_count','pwrite','paddr','bus_state','psel','penable','pready','pslverr']+(['apb_error'] if key=='read' else ['pwdata'])])
        if key=='status':sig=unit('u_spi',[(s,'dec' if s in ('bit_count','response_index') else None) for s in ['spi_sclk','bit_count','cmd_error','apb_error','spi_miso']])
        add('04_spi2apb',key,title,marks[mark]-20,11 if key!='status' else 26,sig,
            spi_event)
    add('04_spi2apb','cs','CS passes through two pclk synchronizer stages',marks['last_cs']-80,8,
        unit('u_spi',[(s,'dec' if s=='bit_count' else None) for s in ['spi_cs_n','cs_meta','cs_sync','bit_count','miso_bit','spi_miso']]),
        lambda v:('9','CLR') if v('u_spi.cs_sync') else None)
    add('01_tt_um_hust_apb_uart','bridge','Tiny Tapeout SPI -> APB -> CFG write',marks['spi_write_data47']-10,10,
        [lane('clk','tb.clk')]+[lane(s.split('.')[-1],'tb.u_tt.'+s,'apb' if s=='bridge.bus_state' else 'dec' if s=='bridge.bit_count' else None) for s in ['bridge.spi_cs_n','bridge.spi_sclk','bridge.spi_mosi','bridge.bit_count','psel','penable','pready','pwrite','paddr','pwdata','bridge.bus_state','core.write_cfg','core.cfg']],
        lambda v:('6','CFG') if v('u_tt.core.write_cfg') else ('4','SETUP') if v('u_tt.psel') else None)
    # The top-level windows share one simulation and the same byte.
    def rows(base,paths):
        def item(path):
            name=path.split('.')[-1]
            kind={'tx_state':'uart','rx_state':'uart','bus_state':'apb'}.get(name)
            if name in ('tx_idx','tx_phase','rx_phase','bit_count','response_index'):kind='dec'
            return lane(name,'tb.'+base+'.'+path,kind)
        return [item(k) for k in paths.split()]
    def at(path,value,after):
        return next(t for t,x in tr.changes('tb.'+path) if x==value and t>marks[after])
    def window(page,key,title,start,cycles,base,paths,event):
        add(page,key,title,start,cycles,[lane('pclk','tb.clk')]+rows(base,paths),event)
    tt='01_tt_um_hust_apb_uart'
    window(tt,'send','SPI CTRL write and UART start',marks['send_data47']-10,11,'u_tt',
        'bridge.spi_sclk bridge.bit_count paddr pwdata psel penable core.tx_data core.start_tx core.cts_sync core.tick core.u_uart_tx.tx_state core.tx',
        lambda v:('6','WR') if v('u_tt.core.start_tx') else ('4','CTS') if v('u_tt.core.u_uart_tx.tx_state')==1 else ('5','START') if v('u_tt.core.u_uart_tx.tx_state')==2 else None)
    start=at('u_tt.core.u_uart_tx.tx_state',2,'send_data47')
    add(tt,'serial','UART 8N1 output after SPI writes',start,176,rows('u_tt','core.tx_data core.u_uart_tx.tx_state core.u_uart_tx.tx_idx core.tx core.tx_done'),
        lambda v:{2:('5','START'),5:('8','STOP'),0:('6','END')}.get(v('u_tt.core.u_uart_tx.tx_state')),stride=160)
    window('04_spi2apb','success','SPI RXDATA read via the integrated APB slave',marks['read_ok_cmd7']-10,11,'u_tt',
        'bridge.bit_count paddr bridge.bus_state psel penable pready pslverr prdata bridge.response core.rx_done',
        lambda v:('6','RD') if v('u_tt.penable') else ('4','SETUP') if v('u_tt.psel') else None)
    add('04_spi2apb','miso','MISO sampled at SPI rising edges, bits 16 to 47',marks['read_ok_cmd7']+760,256,
        rows('u_tt','bridge.bit_count bridge.response_index bridge.response bridge.spi_miso'),
        lambda v:('6','LSB8') if 40<=v('u_tt.bridge.bit_count')<48 else None,stride=80)
    window('04_spi2apb','apb_status','APB error on status bit 55',marks['spi_read_status54']-10,25,'u_spi',
        'spi_sclk bit_count cmd_error apb_error spi_miso',
        lambda v:('9','ERR') if v('u_spi.spi_miso') else None)
    window('05_apb_regs','invalid','Busy TXDATA and zero baud divisor rejected',marks['bad_write']-10,8,'u_regs',
        'paddr pstrb pwdata tx_done penable pslverr tx_data baud',lambda v:('9','ERR') if v('u_regs.pslverr') else None)
    window('06_baud_timing','unity','BAUD=1 and continuous tick',marks['baud_one']-10,7,'u_baud',
        'baud write_baud baud_count baud_limit tick',lambda v:('6','TICK') if v('u_baud.tick') and not v('b_write') else None)
    window('07_uart_tx','interrupt','CTS rises in START, then soft reset in DATA',marks['tx_break']+130,10,'u_tx',
        'cts_sync tick tx_phase tx_state soft_reset tx tx_done',lambda v:('9','RST') if v('tx_soft') else ('5','P15') if v('u_tx.tx_phase')==15 else None)
    rxpage='08_uart_rx'
    for mark,key,title in [('good_rx','store','Final STOP and RXDATA capture'),('bad_rx','errors','Parity and first STOP incorrect'),('last_rx','stop2','Second STOP incorrect')]:
        edge=at('u_core.rx_complete',1,mark)
        if mark=='good_rx':
            window(rxpage,key,title,edge-30,8,'u_core',
                'u_uart_rx.rx_phase u_uart_rx.rx_state u_uart_rx.rx_second_stop rx_complete rx_shift u_apb_regs.rx_data rx_done overrun',
                lambda v:('6','SAVE') if v('u_core.rx_complete') else None)
            window('10_rts_ctrl','release','RXDATA read releases RTS',edge-10,17,'u_core',
                'rx_complete rx_done psel penable u_apb_regs.read_rx prdata rts_n irq',
                lambda v:('6','RD') if v('u_core.u_apb_regs.read_rx') else ('4','FULL') if v('u_core.rx_done') else None)
        else:
            # Capture the registered error flags on the last STOP sample.
            window(rxpage,key,title,edge-20,7,'u_core',
                'rx_sync u_uart_rx.rx_state u_uart_rx.rx_second_stop u_uart_rx.rx_stop_bad rx_parity_bad rx_complete parity_err frame_err rx_done',
                lambda v:('9','ERR') if v('u_core.rx_complete') or v('u_core.frame_err') else None)
    window(rxpage,'bad_parity','Incorrect parity at phase 7',at('u_core.rx_parity_bad',1,'bad_rx')-40,8,'u_core',
        'rx_sync u_uart_rx.rx_phase u_uart_rx.rx_state u_uart_rx.rx_parity rx_parity_bad',lambda v:('9','ERR') if v('u_core.rx_parity_bad') else ('5','SMP') if v('u_core.u_uart_rx.rx_sample') else None)
    window(rxpage,'reject','False start and baud write during START',marks['start_reject']-10,17,'u_rx',
        'rx_sync tick rx_sample write_baud rx_state rx_busy rx_complete',
        lambda v:('9','ABRT') if v('write_baud') else ('5','SMP') if v('u_rx.rx_sample') and v('u_rx.rx_state')==2 else None)
    window('09_irq_ctrl','sources','RX and frame error with independent masking',marks['irq_both']-10,12,'u_irq',
        'ier rx_done frame_err soft_reset irq',lambda v:('9','RST') if v('i_soft') else ('6','IRQ') if v('u_irq.irq') else ('4','MASK') if v('rx_done') else None)
    window(tt,'load','SPI to TXDATA',marks['payload_data47']-10,10,'u_tt',
        'bridge.spi_sclk bridge.bit_count paddr pwdata pwrite psel penable core.tx_data',
        lambda v:('6','WR') if v('u_tt.penable') else ('4','SETUP') if v('u_tt.psel') else None)
    # Source/hardware coverage is observed from all VCD events, not selected plots.
    observed={n:sorted({v for _,v in tr.changes('tb.'+n+'.'+reg) if v is not None}) for n,reg in [('u_tx','tx_state'),('u_rx','rx_state'),('u_spi','bus_state')]}
    assert observed=={'u_tx':[0,1,2,3,4,5],'u_rx':[0,2,3,4,5],'u_spi':[0,1,2]},observed
    assert len({c['page'] for c in charts})==11
    report={'status':'PASS','provenance':'Icarus RTL simulation; deterministic directed scenarios, no random seed',
        'vcd_timescale':'1ps','clock_period_ns':10,'sampling':'2ns after clock transitions; half-cycle plots use5ns/div. TX frames use 160 ns/bit at tick=1. MISO uses 80 ns per SPI bit.',
        'observed_states':observed,'source_sha256':{p.name:hashlib.sha256(p.read_bytes()).hexdigest() for p in sorted((ROOT/'rtl').glob('*.v'))},'charts':charts}
    (HERE/'manifest.json').write_text(json.dumps(report,indent=2)+'\n',encoding='utf-8')
    print(f'WAVEJSON_PASS: {len(charts)} charts /11 modules; all real FSM states observed')

if __name__=='__main__':main()
