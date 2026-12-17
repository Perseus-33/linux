#!/usr/bin/env python3
"""Dedupe + organize ~/Music into Artist/Album/NN - Title.ext.
Losing duplicates are MOVED (not deleted) to ~/Music_duplicates. Manifest: ~/Music_duplicates/manifest.json
Usage: organize-music.py [--apply]  (default: dry run)"""
import os,re,sys,json,shutil,subprocess,collections
R=os.path.expanduser('~/Music'); D=os.path.expanduser('~/Music_duplicates'); apply='--apply' in sys.argv
ALB={'Isolated From Life (2021)':'Isolated From Life','Have a Nice Trip...':'Have A Nice Trip'}
def probe(p):
  o=json.loads(subprocess.run(['ffprobe','-v','error','-show_entries','format=duration,bit_rate:format_tags','-of','json',p],capture_output=True,text=True).stdout)['format']
  t={k.lower():v for k,v in o.get('tags',{}).items()}
  return float(o.get('duration',0)),int(o.get('bit_rate',0)),t
files=[]
for d,_,fs in os.walk(R):
  for f in fs:
    if f.lower().endswith(('.flac','.m4a')):
      p=os.path.join(d,f); dur,br,t=probe(p)
      a=t.get('artist','Unknown').split(';')[0].strip(); al=ALB.get(t.get('album','Unknown'),t.get('album','Unknown'))
      files.append(dict(p=p,ext=f.rsplit('.',1)[1].lower(),dur=dur,br=br,artist=a,album=al,title=t.get('title') or f,trk=int(re.match(r'\d+',t.get('track','0') or '0').group() if re.match(r'\d+',t.get('track','0') or '0') else 0)))
def key(x): return (re.sub(r'[^a-z0-9]','',x['artist'].lower()),re.sub(r'[^a-z0-9]','',x['title'].lower()))
g=collections.defaultdict(list)
for x in files: g[key(x)].append(x)
keep=[];lose=[]
def rank(x): return (x['ext']=='flac', 'iPhone5_FLAC' not in x['p'], x['br'], -len(x['p']))
for v in g.values():
  v.sort(key=lambda x:x['dur']); cl=[]
  for x in v:
    if cl and abs(x['dur']-cl[-1][-1]['dur'])<=2: cl[-1].append(x)
    else: cl.append([x])
  for c in cl:
    c.sort(key=rank,reverse=True); keep.append(c[0]); lose+=c[1:]
def san(s): return re.sub(r'[/\\:*?"<>|]','_',s).strip().rstrip('.') or '_'
moves=[];dest=set()
for x in keep:
  n=f"{x['trk']:02d} - " if x['trk'] else ''
  t=os.path.join(R,san(x['artist']),san(x['album']),san(n+x['title'])+'.'+x['ext'])
  assert t not in dest,t; dest.add(t); moves.append((x['p'],t))
print(len(files),'tracks ->',len(keep),'unique;',len(lose),'duplicates to',D)
for x in lose: print('  dup:',os.path.relpath(x['p'],R))
if not apply: print('DRY RUN'); sys.exit()
man={'dups':[],'moves':[]}
for x in lose:
  t=os.path.join(D,os.path.relpath(x['p'],R)); os.makedirs(os.path.dirname(t),exist_ok=True); shutil.move(x['p'],t); man['dups'].append((x['p'],t))
for s,t in moves:
  if s!=t:
    os.makedirs(os.path.dirname(t),exist_ok=True); shutil.move(s,t); man['moves'].append((s,t))
os.makedirs(D,exist_ok=True); json.dump(man,open(D+'/manifest.json','w'),indent=1)
for d,_,_ in sorted(os.walk(R),key=lambda z:-len(z[0])):
  if d!=R and not os.listdir(d): os.rmdir(d)
print('done')
