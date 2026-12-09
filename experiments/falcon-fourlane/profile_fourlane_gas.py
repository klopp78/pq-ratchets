"""Executed-opcode census without altering the pinned concrete interpreter."""
import inspect,json,sys,hashlib
from pathlib import Path
from collections import Counter
sys.path.insert(0,'tools')
from ratchet import symbolic_evm as S
from ratchet.evm_corpora import corpus_falcon
from ratchet.evm_disasm import NAMES

target=json.loads((Path(S.__file__).resolve().parent/'targets/ethfalcon-ntt64-norm-evm/target.json').read_text())
valid,_=corpus_falcon(target)
data=valid[0]
source,start=inspect.getsourcelines(S.Machine.step_until_halt)
line=start+next(i for i,l in enumerate(source) if 'st.gas += STATIC_GAS.get(op, 0)' in l)
rows=[]
for name in ['falcon122.hex','FalconFourLane.yul.hex','FalconRadix.yul.hex']:
    counts=Counter()
    def trace(frame,event,arg):
        if frame.f_code is S.Machine.step_until_halt.__code__:
            if event=='line' and frame.f_lineno==line:counts[frame.f_locals['op']]+=1
            return trace
        return None
    code=bytes.fromhex(Path(name).read_text().strip().removeprefix('0x'))
    sys.settrace(trace)
    try:r=S.run_concrete(code,data)
    finally:sys.settrace(None)
    assert r[0] and int.from_bytes(r[1],'big')==1
    static=sum(S.STATIC_GAS.get(op,0)*n for op,n in counts.items())
    row={'candidate':name,'bytes':len(code),'gas':r[2],'static_gas':static,
         'dynamic_memory_gas':r[2]-static,'runtime_sha256':hashlib.sha256(code).hexdigest(),
         'witness_sha256':hashlib.sha256(data).hexdigest(),
         'opcodes':{NAMES[op]:n for op,n in sorted(counts.items())}}
    rows.append(row)
Path('fourlane-opcode-census.json').write_text(json.dumps(rows,indent=2)+'\n')
print(json.dumps(rows),flush=True)
