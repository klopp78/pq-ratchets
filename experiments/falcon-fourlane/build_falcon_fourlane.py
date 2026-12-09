"""Four-lane rational NTT prototype, original math; attributed norm prefix PR122/47."""
from pathlib import Path
import json
from random import Random
import sys
sys.path.insert(0,'tools')
from ratchet.evm_corpora import falcon_ntt,falcon_zetas

Q=12289;T=1<<64;M=(1<<256)-1
info=json.loads(Path('falcon-fourlane-bounds.json').read_text())
def projection(row):
    a,b,d=row['a'],row['b'],row['d']
    ga=(a*T*T+b*T*T*T)&M
    gb=(a+b*T+d*T*T)&M
    bound=row['top_coefficient_bound']
    bias=(((bound+1+Q-1)//Q+1)*Q)*T**3
    assert bias+(bound+1)*T**3 < (1<<256)
    return ga,gb,bias

def model(s1,s2,c):
    words=[((s1[2*i]-c[2*i])+T*(s1[2*i+1]-c[2*i+1])+T*T*s2[2*i]+T*T*T*s2[2*i+1])&M for i in range(32)]
    for row in info['schedule']:
        for i in range(row['start'],row['start']+row['width']):
            j=i+row['width'];u=row['a']*words[i];v=row['b']*words[j]
            words[i]=(u+v)&M;words[j]=(u-v)&M
    out=[]
    for row in info['rows']:
        p=(words[row['i']]+row['input_bias']*T**3)&M
        ga,gb,bias=projection(row)
        out.append(((((p*ga+bias)&M)%Q),(((p*gb+bias)&M)%Q)))
    return out

rng=Random(57029)
for n in range(100):
    vectors=[[rng.randrange(Q) for _ in range(64)] for _ in range(3)]
    s1,s2,c=vectors
    fa=falcon_ntt([(a-b)%Q for a,b in zip(s1,c)],falcon_zetas())
    fb=falcon_ntt(s2,falcon_zetas())
    outputs=model(s1,s2,c)
    for j,((a,b),row) in enumerate(zip(outputs,info['rows'])):
        assert a==fa[j]*row['c']%Q and b==fb[j]*row['c']%Q,(n,j,a,b,fa[j],fb[j])

lines=['// SPDX-License-Identifier: CC0-1.0 OR MIT OR Apache-2.0',
       '// Copyright (c) 2026 klopp78. Original four-lane extension with Codex.',
       '// Range validation and padded norm prefix reused from pq-ratchets PR122/47.',
       '// Rational-twiddle idea: PR154. Four-slot packing and shared-scaled projections',
       '// here are new. This prototype is not an official equivalence proof.',
       Path('falcon-fourlane-prefix.txt').read_text().rstrip()]
for i in range(32):
    off=4+64*i
    lines.append(f' mstore({32*i},add(add(sub(calldataload({off}),calldataload({off+4096})),shl(64,sub(calldataload({off+32}),calldataload({off+4128})))),add(shl(128,calldataload({off+2048})),shl(192,calldataload({off+2080})))))')
for row in info['schedule']:
    for i in range(row['start'],row['start']+row['width']):
        j=i+row['width'];a,b=row['a'],row['b']
        u=f'mul(mload({32*i}),{a})' if a!=1 else f'mload({32*i})'
        v=f'mul(mload({32*j}),{abs(b)})' if abs(b)!=1 else f'mload({32*j})'
        plus,minus=('add','sub') if b>=0 else ('sub','add')
        lines.append(f' {{ let u:={u} let v:={v} mstore({32*i},{plus}(u,v)) mstore({32*j},{minus}(u,v)) }}')
lines.append(' let res := 0')
for j,row in enumerate(info['rows']):
    ga,gb,bias=projection(row)
    lines.append(f' {{ let p:=add(mload({32*row["i"]}),0x{row["input_bias"]*T**3:x}) let a:=mod(add(mul(p,0x{ga:x}),0x{bias:x}),12289) let b:=mod(add(mul(p,0x{gb:x}),0x{bias:x}),12289) res:=add(res,addmod(a,mul(b,calldataload({6148+32*j})),12289)) }}')
lines.extend([' mstore(0,eq(add(res,div(mload(2048),4254341)),10000))',' return(0,32)','} }'])
Path('FalconFourLane.yul').write_text('\n'.join(lines)+'\n')
print(json.dumps({'independent_transform_cases':100,'scalar_projection_checks':12800,'max_bound_bits':info['max_top_bound_bits'],'source_chars':sum(len(x)+1 for x in lines)}))
