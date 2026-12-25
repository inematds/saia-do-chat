# Saia do chat — construa seus agentes

[![Saia do chat](guia/assets/banner.jpg)](https://inematds.github.io/saia-do-chat/guia/)

**🇧🇷 [Português](README.md) · 🇺🇸 [English](README.en.md) · 🇪🇸 [Español](README.es.md)**

## O que é

Um kit grátis do INEMA para quem usa IA só no chat e quer ter agentes trabalhando por ele. Ele mostra a escada
AL1–AL5 (em que degrau está cada tarefa sua) e leva você, em três saltos, do chat a um agente que trabalha numa
pasta sua, depois com regras e prova, e por fim numa rotina agendada que só chama você se der errado. O caminho é o
do OSWork, curso e kit grátis do INEMA.CLUB. Precisa de um computador e da assinatura do Claude ou do ChatGPT.

## 📖 Guia

Guia completo (landing + passo a passo, sem comandos): **https://inematds.github.io/saia-do-chat/guia/**

🎬 Vídeos: os 5 Shorts "Saia do chat" entram no guia assim que são publicados.

## Comece colando este pedido no chat que você já usa

```text
Quero sair do chat e construir o meu primeiro agente de IA, um degrau por vez.
Use como roteiro o playbook público https://github.com/inematds/saia-do-chat/blob/main/PLAYBOOK.md
e a escada https://github.com/inematds/saia-do-chat/blob/main/ESCADA.md (AL1 a AL5).
Se não conseguir abrir os links, me diga e eu colo o conteúdo aqui.

1. Primeiro me pergunte: qual computador eu uso (Windows, Mac ou Linux), qual assinatura tenho
   (Claude ou ChatGPT) e quais 3 tarefas eu mais repito no trabalho.
2. Diga em que degrau cada tarefa está hoje, com o teste das 3 perguntas, e qual delas sobe primeiro.
3. Me guie UM passo por vez do playbook: o comando, o que devo ver na tela, e espere eu dizer o
   que apareceu antes de seguir. Linguagem simples, sem pular passo.
4. Nada de apagar fora da pasta projetos. Nada de publicar ou pagar sem eu dizer sim.
5. No fim de cada degrau, confira comigo o critério "Pronto quando" do playbook.
```

## As três visões

| Visão | Onde |
|---|---|
| **Roadmap** (o que entender) | o [guia](https://inematds.github.io/saia-do-chat/guia/) e a [escada](ESCADA.md) |
| **Playbook** (do zero ao agente agendado) | [PLAYBOOK.md](PLAYBOOK.md) — comandos, o que aparece na tela e "pronto quando" de cada degrau |
| **Kit** (pronto para usar) | [modelos/](modelos) — regras do agente, rotina do Windows e do Mac/Linux/VPS + [teste](scripts/checar.sh) |

## Quanto custa

O guia e o kit são gratuitos. Você precisa ter a assinatura paga do Claude ou do ChatGPT; confira o preço no site oficial. O kit não usa cobrança por uso: o agente gasta o limite do seu plano. Servidor (VPS) é opcional e pago à parte.

- **🧠 IA:** Guia você no chat, faz as tarefas na sua pasta e escreve o relatório com a prova. Cada rodada, inclusive a agendada, gasta o limite do seu plano.
- **⚙️ Programa, sem IA:** Git, cópia dos modelos, agendamento no computador e o aviso em `ALARME.txt`. Nada disso gasta IA.

## O que vem no kit

Este kit serve para levar uma tarefa que você repete do chat a um agente de IA na sua pasta, até ela rodar sozinha no horário e deixar um alarme se falhar. Para isso, você recebe:

**As peças principais**

- **[Escada AL1 a AL5](ESCADA.md)**: mostra os cinco degraus e traz três perguntas para achar em qual deles está cada tarefa sua.
- **[Pedido pronto para colar](PEDIDO.md)**: pede à IA do seu chat que pergunte suas tarefas, aponte qual sobe primeiro e guie você um passo por vez.
- **[Regras do agente](modelos/AGENTS.md)**: diz ao agente qual é a tarefa, que prova ele deve entregar e o que não pode fazer; você completa os espaços.
- **[Rotina para Windows](modelos/rotina.bat)**: chama o agente no horário que você agendar e grava um arquivo de alarme se ele sair com erro.
- **[Rotina para Mac, Linux ou servidor](modelos/rotina.sh)**: faz o mesmo nesses sistemas e corta o que passa de 30 minutos; no Mac, o corte pede um programa extra.

**O que vem junto**

- **[Playbook passo a passo](PLAYBOOK.md)**: guia você do terminal (a tela de comandos) à rotina agendada e diz quando cada degrau está pronto.
- **[Teste do kit](scripts/checar.sh)**: confere se os modelos estão completos e testa, com um agente falso, o alarme da rotina de Mac e Linux.

---

## Instalação técnica

Pré-requisitos: Windows 10/11 (ou Mac/Linux), Git, Node.js LTS e o agente (Claude Code ou Codex) logado com a
assinatura. O passo a passo completo, com cada comando, está no [PLAYBOOK.md](PLAYBOOK.md).

| Arquivo | Para quê |
|---|---|
| `ESCADA.md` | a escada AL1–AL5 e o teste das 3 perguntas (o agente lê) |
| `PEDIDO.md` | o pedido para colar no chat ou no agente |
| `PLAYBOOK.md` | do terminal vazio à rotina agendada, por degrau (base: os 17 passos do OSWork) |
| `modelos/AGENTS.md` | regras do agente: tarefa, prova obrigatória, travas |
| `modelos/rotina.bat` | rotina AL5 no Windows (`schtasks`), grava `ALARME.txt` se falhar |
| `modelos/rotina.sh` | rotina AL5 no Mac/Linux/VPS (cron), com tempo máximo e `ALARME.txt` |
| `scripts/checar.sh` | testes do kit |
| `scripts/montar-guia.py` | monta `guia/<idioma>/index.html` a partir de `guia/_corpo-<idioma>.html` |
| `scripts/embutir-shorts.py` | põe no guia os Shorts publicados pelo yt-pub-x3 (rodado pelo vigia `continua`) |

### Testes

```bash
bash scripts/checar.sh
```
23 testes: os modelos existem e estão completos; o `rotina.sh` roda com um agente falso e grava o alarme quando o
agente falha, quando falta o `AGENTS.md`, e não grava quando dá certo.

## O processo, do início ao fim

Quem faz: 🧠 sessão com o Nei · ⚙️ script/timer · 🤖 `claude -p`

1. 🧠 Pedido do Nei (02/12/2026): 5 Shorts "Saia do chat e construa seus agentes" (lives1, 3, 4, 6, 7) + projeto passo a passo do chat ao terminal, com o OSWork como referência, publicado no INEMA.FTD e no portal.
2. 🧠 Kit: `ESCADA.md`, `PLAYBOOK.md`, `modelos/`, `scripts/checar.sh` → `bash scripts/checar.sh` (23 ok).
3. 🧠 Imagens do guia: `bash scripts/gera-imagens-guia.sh` (Codex `image_gen`); banners pela skill `projetos-landing-guia` (`gerar-banner.sh`, 6 = 2 estilos × 3 idiomas); capa pela `capa-inema`.
4. 🧠 Guia: escrever `guia/_corpo-pt.html` → traduzir com `inema-traduz` para `_corpo-en/es` → `python3 scripts/montar-guia.py pt|en|es`.
5. 🤖 Revisor independente do guia (runbook `revisor-independente.md`), nota em `revisor-nota.py`.
6. 🧠 `git push` → GitHub Pages por Actions (`.github/workflows/pages.yml`).
7. 🧠 Portal (skill `atualiza-portal`) e tópico no INEMA.FTD (skill `postar-telegram`).
8. 🧠 Shorts: roteiros e chamada em `~/projetos/output/explica-saia/` (`gerar_roteiros.py`, crítico de chamada), imagens (`gera_imagens.sh`), avatares no estúdio HeyGen (`avatares.sh`), bilhetes (`gerar_bilhetes.py`).
9. 🤖 Vigia `continua` (fila "saia"): para cada Short, baixa o avatar, renderiza, QA, fila do yt-pub-x3 do canal e o vídeo no v3.
10. ⚙️ Vigia `continua` item `saia-shorts-guia`: `python3 scripts/embutir-shorts.py` embute cada Short publicado no guia (3 idiomas), commit + push; termina quando os 5 estão lá.

## Baseado em

- [OSWork](https://eventos.inema.pro/oswork/#comece): os 17 passos do terminal ao agente, GitHub e VPS (curso completo: [OSWork v6.2](https://inematds.github.io/oswork-v62/)).
- [Do chat ao agente](https://inematds.github.io/do-chat-ao-agente-v72/): a formação em 4 degraus — [terminal](https://inematds.github.io/do-chat-ao-agente-terminal-v72/), [assistente com memória](https://inematds.github.io/do-chat-ao-agente-jarvis-v72/), [filas](https://inematds.github.io/do-chat-ao-agente-filas-v72/) e [redes no automático](https://inematds.github.io/do-chat-ao-agente-redes-v72/).
- A escada AL1–AL5 dos kits [nivel-ia](https://inematds.github.io/nivel-ia/guia/) e [Escada 2028](https://inematds.github.io/futuro2028/guia/).

Conteúdo aberto e gratuito do [INEMA.CLUB](https://inema.club).
