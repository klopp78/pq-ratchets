"""Feasibility calculation for rational four-lane NTT; not a submitted theorem."""
import json

q=12289
T=1<<64
tf=T%q
signed=lambda x:(x+q//2)%q-q//2
zetas=[pow(12149,int(f'{i:06b}'[::-1],2),q) for i in range(64)]
def ratio(z):
    choices=[(max(a,abs(signed(a*z))),a,signed(a*z)) for a in range(1,q)]
    return min(choices)[1:]
scale=[1]*32
bound=[1]*32
k=1
width=16
schedule=[]
while width:
    for start in range(0,32,2*width):
        z=zetas[k];k+=1
        a,b=ratio(z)
        for i in range(start,start+width):
            assert scale[i]==scale[i+width]
            new_scale=scale[i]*a%q
            new_bound=abs(a)*bound[i]+abs(b)*bound[i+width]
            scale[i]=scale[i+width]=new_scale
            bound[i]=bound[i+width]=new_bound
        schedule.append({'start':start,'width':width,'a':a,'b':b})
    width//=2
rows=[]
for i in range(32):
    for sign in (1,-1):
        w=sign*zetas[32+i]%q
        inv=lambda x:pow(x,-1,q)
        a=w*inv(scale[i]*pow(tf,3,q)%q)%q
        b=(inv(scale[i]*pow(tf,3,q)%q)-w*inv(scale[i]*pow(tf,4,q)%q))%q
        d=-inv(scale[i]*pow(tf,4,q)%q)%q
        choices=[]
        for c in range(1,q):
            aa,bb,dd=[signed(c*x) for x in (a,b,d)]
            # Conservative absolute bounds, including a q-multiple bias
            # in the highest lane to make the packed transform positive.
            BA=2*q*bound[i]
            BB=q*bound[i]
            input_bias=((BB+q-1)//q+1)*q
            outputA=BA*(abs(aa)+abs(bb))
            outputB=BA*abs(dd)+BB*abs(bb)+(BB+input_bias)*abs(aa)
            choices.append((max(outputA,outputB),c,aa,bb,dd,input_bias))
        best=min(choices)
        rows.append({'i':i,'sign':sign,'growth':bound[i],'scale':scale[i],
                     'top_coefficient_bound':best[0],'bound_bits':best[0].bit_length(),
                     'c':best[1],'a':best[2],'b':best[3],'d':best[4],'input_bias':best[5]})
report={'max_growth':max(bound),'max_top_bound_bits':max(x['bound_bits'] for x in rows),
        'fits_signed_64bit_conservative_bound':all(x['top_coefficient_bound']<(1<<63) for x in rows),
        'rows':rows,'schedule':schedule}
with open('falcon-fourlane-bounds.json','w') as f:json.dump(report,f,indent=2)
print(json.dumps({k:v for k,v in report.items() if k not in ('rows','schedule')}))
