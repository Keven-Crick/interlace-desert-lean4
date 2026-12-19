#!/usr/bin/env python3
"""UNTRUSTED generator (lab helper; not part of the trusted path): emits Lean certificate rows that are each checked by
decide +kernel. It is a parametrized copy of the author's StabilizerHalfLaw verification/generate.py (order NMAX, top
value MTOP, name prefix P). With NMAX=8 MTOP=3256 P='' and the HalfLaw header it reproduces HalfLaw's Table.lean.
For NMAX = 9, 9-vertex matrices use unpack9 (9 bits per row); smaller orders keep the 8-bit unpack.
usage: gen9.py NMAX MTOP PREFIX OUT.lean MODE   (MODE = halflaw | nine)"""
import sys
NMAX=int(sys.argv[1]); MTOP=int(sys.argv[2]); P=sys.argv[3] if sys.argv[3] != "-" else ""; OUT=sys.argv[4]; MODE=sys.argv[5]; SUBDIR=sys.argv[6] if len(sys.argv) > 6 else "Nine"
if MODE=="halflaw":
 HEADER="""module
public import StabilizerHalfLaw.Search
@[expose] public section
namespace StabilizerHalfLaw"""
 FOOTER="end StabilizerHalfLaw"
else:
 HEADER="""module
public import NineCeiling.Basic
@[expose] public section
namespace NineCeiling
open InterlaceDesert StabilizerRigidity StabilizerHalfLaw"""
 FOOTER="end NineCeiling"
from collections import defaultdict,Counter,deque
def lc(g,i):
 a=g[i]
 return tuple(x^(a^(1<<j) if a>>j&1 else 0) for j,x in enumerate(g))
def tail(g):return tuple(x>>1 for x in g[1:])
def ext(g,a):return (a*2,)+tuple(2*x+((a>>i)&1) for i,x in enumerate(g))
def iso(g,h):
 n=len(g)
 d=[x.bit_count() for x in g]; e=[x.bit_count() for x in h]
 if sorted(d)!=sorted(e):return
 choices=[[j for j,m in enumerate(d) if m==k] for k in e]
 order=sorted(range(n),key=lambda i:len(choices[i]))
 p=[-1]*n
 def dfs(t):
  if t==n:return tuple(p)
  i=order[t]
  for j in choices[i]:
   if j not in p and all((g[j]>>v&1)==(h[i]>>u&1) for u,v in enumerate(p) if v>=0):
    p[i]=j
    v=dfs(t+1)
    if v:return v
    p[i]=-1
 return dfs(0)
from functools import cache
@cache
def children(g):
 if not g[0]:return (tail(g),tail(lc(g,0)))
 j=(g[0]&-g[0]).bit_length()-1
 return tail(g),tail(lc(g,0)),tail(lc(lc(g,j),0))
@cache
def q(g):return sum(map(q,children(g))) if g else 1
reps=defaultdict(list)
moves={}
def find(g):
 if g in moves:return moves[g]
 targets=[h for h in reps[len(g)] if q(g)==q(h)]
 todo=deque([(g,())]); seen={g}
 while todo and targets:
  x,path=todo.popleft()
  for h in targets:
   p=iso(x,h)
   if p is not None:
    moves[g]=(h,path,p)
    return moves[g]
  for i in range(len(x)):
   y=lc(x,i)
   if y not in seen:
    seen.add(y);todo.append((y,path+(i,)))
 reps[len(g)].append(g)
 moves[g]=g,(),tuple(range(len(g)))
 return moves[g]
high=[[()]]
find(())
extensions=[]
for n in range(1,NMAX+1):
 extns=[ext(g,a) for g in high[-1] for a in range(2**(n-1))]
 extensions.extend(extns)
 for g in extns: find(g)
 high.append([g for g in reps[n] if q(g)*3**(NMAX-n)>MTOP])
 print(n,len(extns),len(reps[n]),[(g,q(g)) for g in high[-1]],max(map(q,extns)),flush=True,file=sys.stderr)
for n in reversed(range(1,NMAX+1)):
 for g in reps[n]:
  for h in children(g):find(h)
def code(g):
 W=9 if len(g)==9 else 8
 return sum(row<<(W*i) for i,row in enumerate(g))
def U(g):return ('unpack9' if len(g)==9 else 'unpack')
def vname(g):return f'{P}v{len(g)}_{code(g)}'
def cert(g,m):
 h,l,p=find(g)
 return f'(certify {len(g)} {m} {list(l)} {list(p)} ({U(h)} {code(h)}) (by decide +kernel))'
def val(g,m):
 return f'(Maps.value {cert(g,m)} {vname(find(g)[0])})'
def merge(xs):
 if len(xs)==1:return xs[0]
 i=len(xs)//2
 return f'(merge {merge(xs[:i])} {merge(xs[i:])})'
def write(f):
 def out(s): print(s,file=f)
 out(HEADER)
 out("""set_option maxHeartbeats 5000000
set_option maxRecDepth 8192
-- Each path and permutation is checked against its source and target.
-- The auxiliary values below use only shorter previously certified rows.""")
 for n in range(NMAX+1):
  for g in reps[n]:
   m=f'({U(g)} {code(g)})'
   out(f'theorem {vname(g)} : Value {n} {m} {q(g)} :=')
   if not n:
    out('  value_nil')
    continue
   c=children(g)
   j=(g[0]&-g[0]).bit_length()-1
   ts=[f'(trim {m})',f'(trim (toggle {m} 0))',f'(trim (toggle (toggle {m} {j}) 0))']
   a='value_iso' if not g[0] else 'value_node'
   args=' '.join(f'({x}:={q(h)})' for x,h in zip('xyw',c))
   out(f'  {a} {args} {n-1} {m} '+(str(j-1)+' ' if g[0] else '')+'(by decide)')
   for h,t in zip(c,ts):out('    '+val(h,t))
 out(f'theorem {P}lvl0 : Level 0 0 [0] := start')
 for n in range(1,NMAX+1):
  y=n-1;limit=MTOP//(3**(NMAX-n))
  s=list(map(code,high[n]))
  out(f'\n-- All neighbourhood masks for extensions from order {y}.')
  rows=[]
  for i,g in enumerate(high[y]):
   k=code(g)
   row=f'{P}row{n}_{i}'
   rows.append(row)
   blocks=[]
   for u in range(2**y):
    a=ext(g,u);m=f'(extend (unpack {k}) {u})'
    b=f'{P}b{n}_{i}_{u}';blocks.append(b)
    out(f'theorem {b} : Block {y} {limit} {s} {k} {u} {u+1} :=')
    z=f'low {limit} {s} {val(a,m)}' if q(a)<=limit else f'keep {limit} {s} {cert(a,m)}'
    out(f'  singleCase {y} {k} {u} ({z} (by decide))')
   out(f'theorem {row} : Block {y} {limit} {s} {k} 0 {2**y} :=\n  '+merge(blocks))
  out(f'theorem {P}lvl{n} : Level {n} {limit} {s} := by\n  apply advance {P}lvl{y} {limit} {s} (by decide)\n  intro k hk\n  simp at hk')
  if len(rows)==1:out(f'  subst k\n  exact {rows[0]}')
  else:
   out('  rcases hk with '+' | '.join('rfl' for _ in rows))
   for row in rows:out('  · exact '+row)
 out(FOOTER)

def write_nine(outdir, chunk=60):
 import os
 SUB=SUBDIR; os.makedirs(outdir+'/NineCeiling/'+SUB, exist_ok=True)
 OPT = """set_option maxHeartbeats 5000000
set_option maxRecDepth 8192"""
 def hdr(imports):
  return "module\n" + "".join("public import %s\n" % m for m in imports) + "@[expose] public section\nnamespace NineCeiling\nopen InterlaceDesert StabilizerRigidity StabilizerHalfLaw\n" + OPT
 files = {}
 def value_thm(g):
  n=len(g); m=f'({U(g)} {code(g)})'; L=[f'theorem {vname(g)} : Value {n} {m} {q(g)} :=']
  if not n: L.append('  value_nil'); return L
  c=children(g); j=(g[0]&-g[0]).bit_length()-1
  ts=[f'(trim {m})',f'(trim (toggle {m} 0))',f'(trim (toggle (toggle {m} {j}) 0))']
  a='value_iso' if not g[0] else 'value_node'
  args=' '.join(f'({x}:={q(h)})' for x,h in zip('xyw',c))
  L.append(f'  {a} {args} {n-1} {m} '+(str(j-1)+' ' if g[0] else '')+'(by decide)')
  for h,t in zip(c,ts): L.append('    '+val(h,t))
  return L
 # Values: orders 0..NMAX-1 and the levels below NMAX
 L=[hdr(['NineCeiling.Basic'])]
 for n in range(NMAX):
  for g in reps[n]: L+=value_thm(g)
 L.append(f'theorem {P}lvl0 : Level 0 0 [0] := start')
 def level(n,L,rowfiles=None):
  y=n-1;limit=MTOP//(3**(NMAX-n)); s=list(map(code,high[n])); rows=[]
  for i,g in enumerate(high[y]):
   k=code(g); row=f'{P}row{n}_{i}'; rows.append(row); blocks=[]
   B = L if rowfiles is None else rowfiles(i)
   B.append(f'\n-- All neighbourhood masks for extensions of representative {i} from order {y}.')
   for u in range(2**y):
    a=ext(g,u);m=f'(extend (unpack {k}) {u})'
    b=f'{P}b{n}_{i}_{u}';blocks.append(b)
    B.append(f'theorem {b} : Block {y} {limit} {s} {k} {u} {u+1} :=')
    z=f'low {limit} {s} {val(a,m)}' if q(a)<=limit else f'keep {limit} {s} {cert(a,m)}'
    B.append(f'  singleCase {y} {k} {u} ({z} (by decide))')
   B.append(f'theorem {row} : Block {y} {limit} {s} {k} 0 {2**y} :=\n  '+merge(blocks))
  return rows,limit,s
 for n in range(1,NMAX):
  rows,limit,s=level(n,L)
  y=n-1
  L.append(f'theorem {P}lvl{n} : Level {n} {limit} {s} := by\n  apply advance {P}lvl{y} {limit} {s} (by decide)\n  intro k hk\n  simp at hk')
  if len(rows)==1: L.append(f'  subst k\n  exact {rows[0]}')
  else:
   L.append('  rcases hk with '+' | '.join('rfl' for _ in rows))
   for row in rows: L.append('  · exact '+row)
 L.append('end NineCeiling'); files['Values']=L
 # order-NMAX values in chunks
 top=reps[NMAX]; vchunks=[]
 for c0 in range(0,len(top),chunk):
  nm=f'Values{NMAX}_{c0//chunk}'; vchunks.append(nm)
  L=[hdr([f'NineCeiling.{SUB}.Values'])]
  for g in top[c0:c0+chunk]: L+=value_thm(g)
  L.append('end NineCeiling'); files[nm]=L
 imps=[f'NineCeiling.{SUB}.Values']+[f'NineCeiling.{SUB}.'+v for v in vchunks]
 rowL={}
 def rowfile(i):
  if i not in rowL: rowL[i]=[hdr(imps)]
  return rowL[i]
 rows,limit,s=level(NMAX,None,rowfile)
 for i,L in rowL.items(): L.append('end NineCeiling'); files[f'Row{NMAX}_{i}']=L
 L=[hdr([f'NineCeiling.{SUB}.Row%d_%d' % (NMAX,i) for i in rowL])]
 y=NMAX-1
 L.append(f'theorem {P}lvl{NMAX} : Level {NMAX} {limit} {s} := by\n  apply advance {P}lvl{y} {limit} {s} (by decide)\n  intro k hk\n  simp at hk')
 if len(rows)==1: L.append(f'  subst k\n  exact {rows[0]}')
 else:
  L.append('  rcases hk with '+' | '.join('rfl' for _ in rows))
  for row in rows: L.append('  · exact '+row)
 L.append('end NineCeiling'); files['Top']=L
 for nm,L in files.items():
  open(f'{outdir}/NineCeiling/{SUB}/{nm}.lean','w').write("\n".join(L)+"\n")
 return sorted(files)
if MODE=="halflaw":
 with open(OUT,'w') as f:write(f)
else:
 print('modules',write_nine(OUT),file=sys.stderr)
 best=max(reps[NMAX],key=q)
 open(OUT+'/witness.json','w').write(__import__('json').dumps({"n":NMAX,"q":q(best),"rows":list(best),"code":code(best),"vname":vname(best),"max_ext":max(map(q,extensions[-(2**(NMAX-1))*len(high[NMAX-1]):])), "high":[len(h) for h in high], "reps":[len(reps[k]) for k in range(NMAX+1)]}))
print('rows',list(map(len,reps.values())),'moves',dict(Counter(len(p) for _,p,_ in moves.values())),'high',[len(h) for h in high],'ext',len(extensions),file=sys.stderr)
