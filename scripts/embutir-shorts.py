#!/usr/bin/env python3
"""Embute no guia (PT/EN/ES) os 5 Shorts "Saia do chat" assim que o yt-pub-x3 publica cada um.
Idempotente. Lê ~/projetos/output/explica-saia-<peça>/x3-curto.json ({"item": N, "canal": ...}).
Publicado → <figure class="short"> logo depois da marca SHORTS-SAIA nos 3 _corpo, remonta o guia, commit + push.
Última linha: "pronto" quando os 5 estão no guia (para o vigia continua); senão "faltam N"."""
import json, pathlib, re, subprocess, sys
R = pathlib.Path(__file__).resolve().parent.parent
OUT = pathlib.Path.home() / 'projetos/output'
X3 = pathlib.Path.home() / 'projetos/yt-pub-x3'
PECAS = {  # peça: (pt, en, es)
 'l1': ('Saia do chat e construa seus agentes', 'Leave the chat and build your own agents', 'Sal del chat y construye tus agentes'),
 'l3': ('Só sabe usar o chat? Vai perder esse mercado', 'Only know the chat? You will lose this market', '¿Solo sabes usar el chat? Vas a perder este mercado'),
 'l4': ('O agente aguenta tarefas de 16 horas', 'The agent handles 16-hour tasks', 'El agente aguanta tareas de 16 horas'),
 'l6': ('100 mil robôs por ano: saia do chat', '100,000 robots a year: leave the chat', '100 mil robots al año: sal del chat'),
 'l7': ('40% dos projetos de agentes vão fracassar', '40% of agent projects will fail', 'El 40% de los proyectos de agentes fracasará'),
}
MARCA = '<!-- SHORTS-SAIA'

def vid(url):
    m = re.search(r'(?:shorts/|v=|youtu\.be/)([A-Za-z0-9_-]{11})', url or '')
    return m.group(1) if m else None

def publicado(item):
    r = subprocess.run([str(X3 / 'yt-pub-x3'), 'esperar', str(item), '--segundos', '1'], cwd=X3, capture_output=True, text=True)
    m = re.search(r'Publicado: (\S+)', r.stdout)
    return m.group(1) if m else None

mudou, prontos = False, 0
for peca, legendas in PECAS.items():
    f = OUT / f'explica-saia-{peca}/x3-curto.json'
    if not f.exists():
        continue
    url = publicado(json.loads(f.read_text())['item'])
    v = vid(url)
    if not v:
        continue
    prontos += 1
    for i, lang in enumerate(('pt', 'en', 'es')):
        c = R / f'guia/_corpo-{lang}.html'
        t = c.read_text()
        if v in t:
            continue
        fig = (f'<figure class="short"><a href="https://www.youtube.com/shorts/{v}" target="_blank" rel="noopener">'
               f'<img src="https://i.ytimg.com/vi/{v}/hqdefault.jpg" alt="" loading="lazy"><span class="play" aria-hidden="true">▶</span></a>'
               f'<figcaption>{legendas[i]}</figcaption></figure>\n    ')
        a = t.find(MARCA)
        b = t.find('<div class="videos">', a) + len('<div class="videos">\n    ')
        c.write_text(t[:b] + fig + t[b:])
        mudou = True
if mudou:
    for lang in ('pt', 'en', 'es'):
        subprocess.run([sys.executable, str(R / 'scripts/montar-guia.py'), lang], check=True, capture_output=True)
    subprocess.run(['git', 'add', 'guia'], cwd=R, check=True)
    subprocess.run(['git', 'commit', '-q', '-m', f'guia: Shorts "Saia do chat" publicados ({prontos} de 5)'], cwd=R, check=True)
    subprocess.run(['git', 'push', '-q'], cwd=R, check=True)
    print(f'embutidos e publicados: {prontos} de 5')
print('pronto' if prontos == len(PECAS) else f'faltam {len(PECAS) - prontos}')
