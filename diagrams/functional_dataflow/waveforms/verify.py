"""Independent timing/property and rendered-artifact checks for these scenarios."""
from pathlib import Path
import hashlib,json
import xml.etree.ElementTree as E
from build import Trace

H=Path(__file__).resolve().parent
R=H.parents[2]
def main():
    m=json.loads((H/'manifest.json').read_text());t=Trace(H/'.build/timing.vcd')
    for name,sha in m['source_sha256'].items():
        assert hashlib.sha256((R/'rtl'/name).read_bytes()).hexdigest()==sha,name
    counts={'baud_combinational':0,'rx_sample_complete':0,'miso_gate':0,'sync_pipeline':0,'irq_priority':0,'spi_fsm_priority':0}
    def val(n,ns):return t.value('tb.'+n,ns)
    end_ns=int(t.changes("tb.clk")[-1][0])
    for ns in range(7,end_ns,10):
        # This checker independently evaluates source equations from VCD values.
        if val('rst',ns):
            count=val('u_baud.baud_count',ns);acc=val('u_baud.baud_acc',ns);baud=val('baud',ns)
            sm=acc+(baud>>12);limit=(baud&4095) if sm&16 else ((baud&4095)-1)&4095
            assert val('u_baud.baud_sum',ns)==sm and val('u_baud.baud_limit',ns)==limit
            assert val('u_baud.tick',ns)==int(count==limit);counts['baud_combinational']+=1
            sample=val('rx_tick',ns) and val('u_rx.rx_phase',ns)==7
            complete=sample and val('u_rx.rx_state',ns)==5 and (not (val('rxcfg',ns)&4) or val('u_rx.rx_second_stop',ns))
            assert val('u_rx.rx_sample',ns)==int(sample)
            assert val('u_rx.rx_complete',ns)==int(complete);counts['rx_sample_complete']+=1
        assert val('u_spi.spi_miso',ns)==int(not val('u_spi.cs_sync',ns) and val('u_spi.miso_bit',ns));counts['miso_gate']+=1
        edge=ns-2;pre=edge-.001;post=edge+.001
        if val('rst',pre):
            assert val('u_sync.meta',post)==val('din',pre)
            assert val('u_sync.dout',post)==val('u_sync.meta',pre);counts['sync_pipeline']+=1
            ier=val('ier',pre)
            cond=(ier&1 and val('tx_done',pre)) or (ier&2 and val('rx_done',pre)) or (ier&4 and any(val(n,pre) for n in ('parity_err','frame_err','overrun')))
            expected=0 if val('i_soft',pre) else int(bool(cond))
            assert val('u_irq.irq',post)==expected;counts['irq_priority']+=1
            state=val('u_spi.bus_state',pre);bc=val('u_spi.bit_count',pre);cmd=val('u_spi.command_bits',pre)
            rise=val('u_spi.sclk_sync',pre) and not val('u_spi.sclk_prev',pre)
            launch=not val('u_spi.cs_sync',pre) and rise and bc<56 and ((bc==7 and not (cmd&64) and not(cmd&56)) or (bc==47 and val('u_spi.pwrite',pre) and not val('u_spi.cmd_error',pre)))
            expected=1 if launch else 2 if state==1 else (0 if val('ready',pre) else 2) if state==2 else 0
            assert val('u_spi.bus_state',post)==expected;counts['spi_fsm_priority']+=1
    changes=t.changes('tb.u_tx.tx_idx')
    idx_times=[ns for ns,v in changes if v not in (0,None)]
    assert len(idx_times)==7 and all(b-a==160 for a,b in zip(idx_times,idx_times[1:]))
    # Preserve every displayed sample and use regular spacing in each chart.
    for c in m['charts']:
        ts=c['sample_times_ns'];assert all(b-a==c['stride_ns'] for a,b in zip(ts,ts[1:]))
        for name,vs in c['values'].items():assert vs==[t.value(name,ns) for ns in ts]
        source=json.loads((H/'sources'/(c['slug']+'.json')).read_text())
        assert all(len(s['wave'])==len(ts) for s in source['signal'])
        svg=(H/'renders'/(c['slug']+'.svg')).read_text()
        E.fromstring(svg);assert 'light-dark(' not in svg
        assert (H/'renders'/(c['slug']+'.png')).stat().st_size>1000
    assert len({c['page'] for c in m['charts']})==11 and len(m['charts'])==40
    by_slug={c['slug']:c for c in m['charts']}
    assert len(by_slug)==len(m['charts'])
    def data(slug,signal):
        return by_slug[slug]['values']['tb.'+signal]
    top='01_tt_um_hust_apb_uart__'
    assert data(top+'serial','u_tt.core.tx')==[0]+[(0x53>>i)&1 for i in range(8)]+[1,1]
    assert data('04_spi2apb__miso','u_tt.bridge.spi_miso')==[(0x53>>i)&1 for i in reversed(range(32))]
    assert data('04_spi2apb__miso','u_tt.bridge.response_index')==list(reversed(range(32)))
    assert data('04_spi2apb__success','u_tt.bridge.response')[-1]==0x53
    assert data('04_spi2apb__read','u_spi.apb_error')[-1]==1
    assert data('08_uart_rx__store','u_core.u_apb_regs.rx_data')[-1]==0xA5
    for key,parity in [('errors',1),('stop2',0)]:
        assert data('08_uart_rx__'+key,'u_core.parity_err')[-1]==parity
        assert data('08_uart_rx__'+key,'u_core.frame_err')[-1]==1
    assert data('08_uart_rx__reject','u_rx.rx_sample').count(1)==2
    assert data('05_apb_regs__invalid','u_regs.pslverr').count(1)==4
    assert set(data('06_baud_timing__unity','u_baud.tick')[4:])=={1}
    assert data('10_rts_ctrl__release','u_core.rts_n')==data('10_rts_ctrl__release','u_core.rx_done')
    result={'status':'PASS','clock_ns':10,'scenarios_passed':True,'properties_checked':counts,
            'tx_index_intervals_ns':[b-a for a,b in zip(idx_times,idx_times[1:])],
            'waveforms':len(m['charts']),'modules':11,'rtl_files_unchanged':11,'observed_states':m['observed_states'],
            'scope':'Deterministic functional RTL scenarios and timing/source/render checks; no formal proof, synthesis, STA or analog metastability simulation.'}
    (H/'VERIFICATION.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
    print(json.dumps(result,indent=2))
if __name__=='__main__':main()
