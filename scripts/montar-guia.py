#!/usr/bin/env python3
"""Monta guia/<lang>/index.html: <head>+CSS e scripts do guia de referência (espera-sem-voce, padrão v2) + corpo do idioma.
Uso: montar-guia.py pt|en|es   (lê guia/_corpo-<lang>.html e guia/_meta-<lang>.txt opcional)"""
import sys, pathlib, re
R = pathlib.Path(__file__).resolve().parent.parent
lang = sys.argv[1]
ref = pathlib.Path.home() / 'projetos/espera-sem-voce/guia' / ('' if lang == 'pt' else lang) / 'index.html'
t = ref.read_text()  # scripts já traduzidos no idioma
META = {
 'pt': ('pt-BR', 'Saia do chat — construa seus agentes, um degrau por vez',
        'Kit grátis do INEMA: saia do chat e construa seus agentes. A escada AL1–AL5, três saltos (pasta, regras com prova, rotina com alarme) e o caminho do OSWork.',
        'Você ainda vive no chat. Quem saiu tem agentes. Kit grátis no inema.club, direto na internet.'),
 'en': ('en', 'Leave the chat — build your own agents, one step at a time',
        'Free INEMA kit: leave the chat and build your own agents. The AL1–AL5 ladder, three jumps (folder, rules with proof, routine with alarm) and the OSWork path.',
        'You still live in the chat. Those who left have agents. Free kit at inema.club, right on the internet.'),
 'es': ('es', 'Sal del chat — construye tus agentes, un escalón a la vez',
        'Kit gratis de INEMA: sal del chat y construye tus agentes. La escalera AL1–AL5, tres saltos (carpeta, reglas con prueba, rutina con alarma) y el camino de OSWork.',
        'Todavía vives en el chat. Quien salió tiene agentes. Kit gratis en inema.club, directo en internet.'),
}
hl, title, desc, ogd = META[lang]
base = 'https://inematds.github.io/saia-do-chat/guia/'
img = base + 'assets/banner' + ('' if lang == 'pt' else '-' + lang) + '.jpg'
style = t[t.find('<style>'):t.find('</style>') + 8]
scripts = t[t.rfind('</footer>') + 9:t.rfind('</body>')].replace('espera-sem-voce-theme', 'saia-do-chat-theme')
head = f'''<!DOCTYPE html>
<!-- Guia ({lang}) do kit "Saia do chat" (inematds/saia-do-chat). Montado por scripts/montar-guia.py a partir de guia/_corpo-{lang}.html. -->
<html lang="{hl}">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{title}</title>
<meta name="description" content="{desc}">
<meta property="og:title" content="{title}">
<meta property="og:description" content="{ogd}">
<meta property="og:image" content="{img}">
<link rel="alternate" hreflang="pt-BR" href="{base}">
<link rel="alternate" hreflang="en" href="{base}en/">
<link rel="alternate" hreflang="es" href="{base}es/">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Sora:wght@600;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
'''
corpo = (R / f'guia/_corpo-{lang}.html').read_text()
out = R / ('guia/index.html' if lang == 'pt' else f'guia/{lang}/index.html')
EXTRA = '<style>/* padrão v2 (27/11/2026): manchete em 3 linhas, banner alinhado ao topo */\n.manchete{font-size:clamp(1.7rem,3.6vw,2.5rem)!important}\n@media (max-width:760px){.manchete{font-size:clamp(1.6rem,6.4vw,2.2rem)!important}}\n.hero .f2{align-self:start!important}</style>\n'
out.write_text(head + style + EXTRA + '\n</head>\n<body>\n\n' + corpo + '\n' + scripts + '</body>\n</html>\n')
print(out, len(out.read_text()))
