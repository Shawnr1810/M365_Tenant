"""Client Sherpa pour Claude : pilote le navigateur du relais.
SHERPA_URL=https://<domaine du relais> python3 sherpa.py <commande>
  etat <serie>                 nombre publie, derniers titres, brouillons
  fin <serie>                  fin du dernier episode en ligne
  lectures <serie>             lectures par episode : 1-20 en entier, puis 9 par tranche de 20, jusqu'a zero
  extrait <id du bloc> <N>     recopie le bloc lu dans Claude Docs vers epN.txt / epN.titre
  publie <serie> <N> [essai]   publie epN.txt apres controle mot a mot (essai : sans publier)
  outil <nom> '<json>'         appel direct d'un outil du navigateur
Sort « PUBLIE », « A VERIFIER » ou « ARRET: raison ».
"""
import sys,re,time,json,os,glob,subprocess,tempfile
U=os.environ.get('SHERPA_URL','').rstrip('/')+'/mcp'; SF=os.path.join(os.path.dirname(os.path.abspath(__file__)),'sid')
def post(body,sid=None):
    f=tempfile.NamedTemporaryFile('w',delete=False); json.dump(body,f); f.close()
    a=['curl','-sS','-m','100','-D','-','-H','content-type: application/json','-H','accept: application/json, text/event-stream','--data-binary','@'+f.name,U]
    if sid: a[1:1]=['-H','mcp-session-id: '+sid]
    r=subprocess.run(a,capture_output=True,text=True); os.unlink(f.name); return r.stdout+r.stderr
def start():
    o=post({'jsonrpc':'2.0','id':0,'method':'initialize','params':{'protocolVersion':'2025-06-18','capabilities':{},'clientInfo':{'name':'claude','version':'1'}}})
    s=[l.split(':',1)[1].strip() for l in o.splitlines() if l.lower().startswith('mcp-session-id')]
    if not s: print(o[-800:]); sys.exit(1)
    open(SF,'w').write(s[0]); post({'jsonrpc':'2.0','method':'notifications/initialized'},s[0]); return s[0]
def call(n,a):
    sid=open(SF).read() if os.path.exists(SF) else start()
    for i in range(2):
        o=post({'jsonrpc':'2.0','id':1,'method':'tools/call','params':{'name':n,'arguments':a}},sid)
        j=[l[6:] for l in o.splitlines() if l.startswith('data: ')] or [l for l in o.splitlines() if l.startswith('{')]
        if j and '"result"' in j[-1]:
            out=[]
            for c in json.loads(j[-1])['result']['content']:
                if c['type']=='text': out.append(c['text'])
                elif c['type']=='image':
                    import base64; p=os.path.join(os.path.dirname(SF),'ecran.png'); open(p,'wb').write(base64.b64decode(c['data'])); out.append('image '+p)
            return '\n'.join(out)
        if i==0: sid=start()
    return o[-800:]
B='https://sherpa.pocketfm.com/'
def stop(m): print('ARRET:',m); sys.exit(1)
def snap():
    s=call('browser_snapshot',{})
    if '```yaml' not in s: stop('relais: '+s[:300])
    return s
def ouvre(u,test,n=20):
    for _ in range(6):
        o=call('browser_navigate',{'url':u})
        if 'beforeunload' not in o: break
        call('browser_handle_dialog',{'accept':False}); time.sleep(8)
    else: stop('enregistrement Sherpa bloque')
    for _ in range(n):
        time.sleep(2); s=snap()
        if test(s): time.sleep(1); return snap()
    stop('page non chargee '+u+' '+s[:200])
def ref(s,pat):
    m=re.search(r'(?:'+pat+r')[^\n]*?\[ref=(\w+)\]',s); return m and m.group(1)
def clic(s,pat,quoi):
    r=ref(s,pat)
    if not r: stop('introuvable: '+quoi)
    o=call('browser_click',{'element':quoi,'target':r,'ref':r})
    if '### Error' in o: stop(quoi+': '+o[:300])
def touche(k): call('browser_press_key',{'key':k})
def bloc(s):
    i=s.find('textbox "Text editor"'); i=s.rfind('\n',0,i)+1; L=s[i:].split('\n'); d=len(L[0])-len(L[0].lstrip()); out=[L[0]]
    for x in L[1:]:
        if x.strip() and len(x)-len(x.lstrip())<=d: break
        out.append(x)
    return '\n'.join(out)
def lignes(b):
    out=[]
    for l in b.splitlines()[1:]:
        m=re.match(r'\s*- [\w ]+(?:"(?:[^"\\]|\\.)*" )?(?:\[[^\]]*\] ?)*: (.*)$',l) or re.match(r'\s*- text: (.*)$',l)
        if m:
            v=m.group(1).strip()
            if v[:1]=='"':
                try: v=json.loads(v)
                except Exception: pass
            out.append(v)
    return out
def paras(b):
    l=[x for x in b.splitlines()[1:] if x.strip()]
    if not l: return 0
    i=len(l[0])-len(l[0].lstrip()); n=0
    for x in l:
        k=len(x)-len(x.lstrip())
        if k<i: break
        if k==i: n+=1
    return n
def nu(t): return re.sub(r'\s+','',t).replace('\u2019',"'").replace('\u2018',"'").replace('\u201c','"').replace('\u201d','"')
def etat(book):
    p=lambda s:re.search(r'tab "Published (\d+)"',s)
    s=ouvre(B+'book-details/'+book+'?tab=published',lambda s:p(s) and re.search(r'button "\d+\. ',s)); n=int(p(s).group(1))
    t=re.findall(r'button "(\d+)\. ((?:[^"\\]|\\.)*)"',s)
    return n,t,s
def finit():
    for q in ('Continue writing','Continue without message'):
        time.sleep(2); s=snap(); r=ref(s,'button "%s"'%q)
        if r: call('browser_click',{'element':q,'target':r,'ref':r})
    time.sleep(2)
def ecrire(T,titre,repris,u):
    E='textbox "Text editor"'; clic(snap(),E,'editeur'); touche('Control+a'); touche('Delete'); time.sleep(.7); r=ref(snap(),E)
    o=call('browser_type',{'element':'editeur','target':r,'ref':r,'text':T})
    if '### Error' in o: stop('saisie '+o[:300])
    touche('Control+a'); touche('Control+c'); time.sleep(.7); touche('Delete'); time.sleep(.7); touche('Control+Shift+v'); time.sleep(3)
    if repris: time.sleep(6); return
    s=snap(); r=ref(s,r'button(?= \[ref=\w+\][^\n]*\n\s*- paragraph \[ref=\w+\]: (?:\d+\. )?Untitled Episode)')
    if not r: stop('titre introuvable '+u)
    call('browser_click',{'element':'titre','target':r,'ref':r}); time.sleep(1.5)
    r=ref(snap(),'textbox "Enter Episode title"')
    if not r: stop('champ titre '+u)
    call('browser_type',{'element':'titre','target':r,'ref':r,'text':titre,'submit':True}); time.sleep(6)
def publie(book,num,titre):
    T=open('ep%d.txt'%num).read().strip('\n'); nb=len([x for x in T.split('\n') if x.strip()])
    if len(T.split())<1000: stop('texte trop court')
    n,t,_=etat(book)
    if n!=num-1 or max(int(x[0]) for x in t)!=num-1: stop('Sherpa a %d episodes, %d impossible'%(n,num))
    if any(re.split(' Publish(?:ed| scheduled) on',b)[0].lower()==titre.lower() for a,b in t): stop('titre deja utilise')
    s=ouvre(B+'book-details/'+book+'?tab=draft',lambda s:'New episode' in s)
    r=ref(s,r'button "\d+\. (?:Untitled Episode|(?i:%s)) Last'%re.escape(titre))
    if r: call('browser_click',{'element':'brouillon','target':r,'ref':r})
    else: clic(s,'button "New episode"','New episode')
    for _ in range(15):
        time.sleep(2); s=snap(); u=re.search(r'Page URL: (\S+/editor/\S+chapterId=\S+)',s)
        if u: break
    else: stop('editeur non ouvert')
    u=u.group(1); s=ouvre(u,lambda s:'Text editor' in s and ('Untitled Episode' in s or titre.lower() in s.lower()))
    repris='Untitled Episode' not in s
    if not repris and 'Write your story here' not in s: stop('brouillon non vide '+u)
    if not repris or nu(''.join(lignes(bloc(s))))!=nu(T) or len(lignes(bloc(s)))<nb: ecrire(T,titre,repris,u)
    s=ouvre(u,lambda s:('/5,000' in s or re.search(r'[\d,]+ words',s)) and 'Text editor' in s and 'Write your story here' not in s); L=lignes(bloc(s)); print('paragraphes editeur',paras(bloc(s)),'/',nb)
    if nu(''.join(L))!=nu(T) or len(L)<nb or paras(bloc(s))!=nb or not re.search(r': (?:%d\. )?'%num+re.escape(titre.lower()),s.replace('"','').lower()): stop('texte ou titre enregistre different (%d blocs/%d), rien publie %s'%(len(L),nb,u))
    if sys.argv[-1]=='essai': print('ESSAI OK, rien publie',u); return
    clic(s,r'button "Publish"','Publish')
    for _ in range(25):
        time.sleep(3); s=snap()
        if re.search(r'Episode \d+ published!',s): break
        if 'already exists' in s: stop('titre deja pris '+u)
        for q in ('Confirm and publish','Publish without feedback','Publish now'):
            r=ref(s,'button "%s"(?! \\[disabled)'%q)
            if r: call('browser_click',{'element':q,'target':r,'ref':r}); break
    else: print('succes non vu, controle du compteur')
    finit(); n2,t2,_=etat(book); d=[a for a,b in t2 if re.split(' Publish(?:ed| scheduled) on',b)[0].lower()==titre.lower()]
    print(('PUBLIE' if n2==num and len(d)==1 else 'A VERIFIER'),num,titre,'| en ligne:',n2,'| meme titre:',len(d))
def extrait(deb,num):
    """Le texte vient tel quel du resultat Claude Docs garde dans les journaux de session : rien n'est retape."""
    def docs(o):
        if isinstance(o,str):
            k=o.find('{"verdict"')
            if k>=0 and '"selection"' in o:
                try: yield json.JSONDecoder().raw_decode(o[k:])[0]
                except ValueError: pass
        elif isinstance(o,dict):
            for v in o.values(): yield from docs(v)
        elif isinstance(o,list):
            for v in o: yield from docs(v)
    F=[f for f in glob.glob(os.path.expanduser('~/.claude/projects/**/*'),recursive=True) if f.endswith(('.jsonl','.json','.txt'))]
    for f in sorted(F,key=os.path.getmtime,reverse=True):
        brut=open(f,errors='replace').read()
        if deb not in brut or 'selection' not in brut: continue
        for l in (reversed(brut.splitlines()) if f.endswith('.jsonl') else [brut]):
            if deb not in l: continue
            try: o=json.loads(l) if f.endswith('.jsonl') else l
            except ValueError: continue
            for d in docs(o):
                sel=[x['text'] for x in d.get('data',{}).get('selection',[])]
                if sel and sel[0].startswith('Ép. %s '%num) and re.match("FIN DE L.ÉPISODE %s$"%num,sel[-1].strip()):
                    titre=re.split(r' [—–-] STATUT',sel[0])[0].split(' — ')[-1].strip(); T=sel[1:-1]
                    open('ep%s.txt'%num,'w').write('\n'.join(T)); open('ep%s.titre'%num,'w').write(titre)
                    print(titre,'|',len(T),'paragraphes |',len(' '.join(T).split()),'mots |',T[0][:70],'...',T[-1][-70:]); return
    stop('bloc introuvable : lire le bloc entier avec Claude Docs (search blocks first/last), puis relancer')
if __name__=='__main__':
    c=sys.argv[1]
    if c=='etat':
        n,t,s=etat(sys.argv[2]); print('publies:',n,'| derniers:',[a+'. '+re.split(' Publish(?:ed| scheduled) on',b)[0] for a,b in sorted(t,key=lambda x:-int(x[0]))[:3]])
        d=ouvre(B+'book-details/'+sys.argv[2]+'?tab=draft',lambda s:'New episode' in s)
        print('brouillons:',re.findall(r'button "(\d+\. [^"]*)"',d))
    if c=='lectures':
        n,t,s=etat(sys.argv[2]); m=re.search(r'Total listeners\n(?:.*\n){1,3}?.*?: "?([\d.,]+[KkM]?)',s); print('publies:',n,'| auditeurs:',m and m.group(1),flush=True)
        d={}; haut=min(n,20)
        while haut>0:
            r=ref(snap(),r'button "(?:All \d+ episodes|Episodes? \d+-\d+)"')
            if r: call('browser_click',{'element':'liste','target':r,'ref':r}); clic(snap(),r'menuitem "Episodes? %d(?:-\d+)?"'%haut,'tranche %d'%haut)
            bas=(haut-1)//20*20; e=[]
            for i in range(8):
                time.sleep(1.2); e=re.findall(r'button "(\d+)\. ((?:[^"\\]|\\.)*)"[^\n]*?\[ref=(\w+)\]',snap())
                e=[x for x in e if bas<int(x[0])<=haut]
                if len(e)==haut-bas or e and haut>20: break
                if e: call('browser_hover',{'element':'episode','target':e[-1][2],'ref':e[-1][2]})
            for x,y,_ in e: p=re.search(r'([\d.,]+[KkM]?) plays?\b',y); d[int(x)]=p.group(1) if p else '?'
            print(' '.join('%s:%s'%(x[0],d[int(x[0])]) for x in reversed(e)),flush=True)
            if haut==n or e and all(d[int(x[0])]=='0' for x in e): break
            haut=min(n,haut+20)
    if c=='fin':
        n,t,s=etat(sys.argv[2]); num=max(int(x[0]) for x in t)
        clic(s,r'button "%d\. '%num,'episode %d'%num)
        for _ in range(15):
            time.sleep(2); s=snap()
            if 'Read' in s and 'words' in s or len(s)>9000: break
        print(num,' '.join(lignes(s))[-1500:])
    if c=='publie': publie(sys.argv[2],int(sys.argv[3]),open('ep%s.titre'%sys.argv[3]).read())
    if c=='extrait': extrait(sys.argv[2],sys.argv[3])
    if c=='outil': print(call(sys.argv[2],json.loads(sys.argv[3]) if len(sys.argv)>3 else {}))
