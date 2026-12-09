"""Concrete pinned EVM comparisons for the four-lane NTT prototype."""
from pathlib import Path
import sys,json
sys.path.insert(0,'tools')
from ratchet.symbolic_evm import run_concrete
from ratchet import symbolic_evm as S
from ratchet.evm_corpora import corpus_falcon,falcon_instance,encode
targetdir=Path(S.__file__).resolve().parent/'targets/ethfalcon-ntt64-norm-evm'
target=json.loads((targetdir/'target.json').read_text())
reference=bytes.fromhex((targetdir/'reference.hex').read_text().strip().removeprefix('0x'))
filename=sys.argv[1] if len(sys.argv)>1 else 'FalconFourLane.yul.hex'
code=bytes.fromhex(Path(filename).read_text().strip())
valid,bad=corpus_falcon(target)
extra=[encode(target['selector'],sum(falcon_instance('fourlane-independent',i,180),[])) for i in range(8)]
rows=[]
for i,data in enumerate(valid+bad+extra):
    a,b=run_concrete(reference,data),run_concrete(code,data)
    assert a[0]==b[0] and (not a[0] or a[1]==b[1]),('mismatch',i,a,b)
    row={'case':i,'ok':b[0],'reference_gas':a[2],'candidate_gas':b[2]}
    rows.append(row);print(row,flush=True)
Path(Path(filename).stem+'-results.json').write_text(json.dumps({'diagnostic_only':True,'candidate':filename,'bytes':len(code),'rows':rows},indent=2)+'\n')
