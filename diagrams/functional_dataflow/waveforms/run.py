"""Rebuild measured WaveDrom sources/exports from the canonical rtl/ tree.

Requires npm ci, Python3, Node20+, and Icarus12 (native or Windows WSL).
Does not modify the canonical drawio; integration is a separate explicit step.
"""
from pathlib import Path
import os,shlex,shutil,subprocess,sys

H=Path(__file__).resolve().parent;R=H.parents[2]
def main():
    (H/'.build').mkdir(exist_ok=True)
    if shutil.which('iverilog') and shutil.which('vvp'):
        subprocess.run(['iverilog','-g2012','-s','tb','-o',str(H/'.build/timing.vvp'),str(H/'tb_timing.sv'),*[str(p) for p in sorted((R/'rtl').glob('*.v'))]],check=True)
        with (H/'.build/simulation.log').open('w') as out:
            subprocess.run(['vvp','timing.vvp'],cwd=H/'.build',stdout=out,stderr=subprocess.STDOUT,check=True)
    elif os.name=='nt' and shutil.which('wsl'):
        path='/mnt/'+H.drive[0].lower()+H.as_posix()[2:]
        cmd='cd '+shlex.quote(path)+' && iverilog -g2012 -s tb -o .build/timing.vvp tb_timing.sv ../../../rtl/*.v && cd .build && vvp timing.vvp > simulation.log'
        subprocess.run(['wsl','-e','sh','-lc',cmd],check=True)
    else:raise SystemExit('Icarus Verilog (iverilog/vvp) or configured WSL is required.')
    subprocess.run([sys.executable,'build.py'],cwd=H,check=True)
    subprocess.run(['node','render.mjs'],cwd=H,check=True)
    subprocess.run([sys.executable,'verify.py'],cwd=H,check=True)

if __name__=='__main__':main()
