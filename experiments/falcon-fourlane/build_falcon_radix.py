"""Four rational NTT lanes with positive q-multiple-radix digit recovery."""
from pathlib import Path
import json,sys
from random import Random
sys.path.insert(0,'tools')
from ratchet.evm_corpora import falcon_ntt,falcon_zetas

Q=12289;T=Q*(1<<52);M=(1<<256)-1
info=json.loads(Path('falcon-fourlane-bounds.json').read_text())
def biases(i):
    L=info['rows'][2*i]['growth']
    ba=Q*(2*L+1);bb=Q*(L+1)
    bias=ba*(1+T)+bb*(T*T+T*T*T)
    maxword=(4*Q*L+Q)*(1+T)+(2*Q*L+Q)*(T*T+T*T*T)
    assert maxword<1<<256
    return bias,maxword
zetas=falcon_zetas()
def model(s1,s2,c):
    words=[((s1[2*i]-c[2*i])+T*(s1[2*i+1]-c[2*i+1])+T*T*s2[2*i]+T*T*T*s2[2*i+1])&M for i in range(32)]
    for row in info['schedule']:
        for i in range(row['start'],row['start']+row['width']):
            j=i+row['width'];u=row['a']*words[i];v=row['b']*words[j]
            words[i]=(u+v)&M;words[j]=(u-v)&M
    outputs=[]
    for i in range(32):
        p=(words[i]+biases(i)[0])&M
        a,b,c,d=[(p//T**j)%Q for j in range(4)]
        w=zetas[32+i]
        outputs.extend([((a+w*b)%Q,(c+w*d)%Q),((a-w*b)%Q,(c-w*d)%Q)])
    return outputs
rng=Random(850260)
for n in range(200):
    vectors=[[rng.randrange(Q) for _ in range(64)] for _ in range(3)]
    s1,s2,c=vectors
    fa=falcon_ntt([(a-b)%Q for a,b in zip(s1,c)],zetas)
    fb=falcon_ntt(s2,zetas)
    for j,(a,b) in enumerate(model(s1,s2,c)):
        scale=info['rows'][2*(j//2)]['scale']
        assert a==fa[j]*scale%Q and b==fb[j]*scale%Q,(n,j,a,b,fa[j],fb[j])
lines=['// SPDX-License-Identifier: CC0-1.0 OR MIT OR Apache-2.0',
       '// Original four-lane rational NTT with q-multiple radix, klopp78/Codex.',
       '// Range checks and padded norm prefix: pq-ratchets PR122/47.',
       '// Rational-twiddle precedent: PR154; new four-lane digit recovery here.',
       Path('falcon-fourlane-prefix.txt').read_text().rstrip()]
for i in range(32):
    off=4+64*i
    lines.append(f' mstore({32*i},add(add(sub(calldataload({off}),calldataload({off+4096})),mul({T},sub(calldataload({off+32}),calldataload({off+4128})))),add(mul({T*T},calldataload({off+2048})),mul({T*T*T},calldataload({off+2080})))))')
for row in info['schedule']:
    for i in range(row['start'],row['start']+row['width']):
        j=i+row['width'];a,b=row['a'],row['b']
        u=f'mul(mload({32*i}),{a})' if a!=1 else f'mload({32*i})'
        v=f'mul(mload({32*j}),{abs(b)})' if abs(b)!=1 else f'mload({32*j})'
        plus,minus=('add','sub') if b>=0 else ('sub','add')
        lines.append(f' {{ let u:={u} let v:={v} mstore({32*i},{plus}(u,v)) mstore({32*j},{minus}(u,v)) }}')
lines.append(' let res := 0')
for i in range(32):
    w=zetas[32+i];bias,_=biases(i)
    lines.append(f' {{ let p:=add(mload({32*i}),{bias}) let a:=mod(p,12289) let b:=mod(div(p,{T}),12289) let c:=mod(div(p,{T*T}),12289) let d:=mod(div(p,{T*T*T}),12289) let wb:=mul(b,{w}) let wd:=mul(d,{w}) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload({6148+64*i})),12289)) res:=add(res,addmod(sub(add(a,{Q*Q}),wb),mul(sub(add(c,{Q*Q}),wd),calldataload({6180+64*i})),12289)) }}')
lines.extend([' mstore(0,eq(add(res,div(mload(2048),4254341)),10000))',' return(0,32)','} }'])
text='\n'.join(lines)+'\n'
Path('FalconRadix.yul').write_text(text)
print(json.dumps({'transform_cases':200,'scalar_projection_checks':25600,'max_final_word_bits':max(biases(i)[1].bit_length() for i in range(32)),'source_chars':len(text)}))
