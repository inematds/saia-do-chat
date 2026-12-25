# Leave the chat — build your agents

[![Leave the chat](guia/assets/banner-en.jpg)](https://inematds.github.io/saia-do-chat/guia/en/)

**🇧🇷 [Português](README.md) · 🇺🇸 [English](README.en.md) · 🇪🇸 [Español](README.es.md)**

## What it is

A free INEMA kit for people who only use AI in the chat and want agents working for them. It shows you the AL1–AL5 ladder (which rung each of your tasks is on) and takes you, in three jumps, from the chat to an agent that works in a folder of yours, then with rules and proof, and finally to a scheduled routine that only calls you if something goes wrong. The path is the one from OSWork, INEMA.CLUB's free course and kit. You need a computer and a Claude or ChatGPT subscription.

## 📖 Guide

Full guide (landing + step by step, no commands): **https://inematds.github.io/saia-do-chat/guia/en/**

🎬 Videos: the 5 "Leave the chat" Shorts are added to the guide as soon as they are published.

## Start by pasting this request into the chat you already use

```text
I want to leave the chat and build my first AI agent, one rung at a time.
Use as your script the public playbook https://github.com/inematds/saia-do-chat/blob/main/PLAYBOOK.md
and the ladder https://github.com/inematds/saia-do-chat/blob/main/ESCADA.md (AL1 to AL5).
If you can't open the links, tell me and I'll paste the content here.

1. First ask me: which computer I use (Windows, Mac or Linux), which subscription I have
   (Claude or ChatGPT) and which 3 tasks I repeat the most at work.
2. Tell me which rung each task is on today, using the 3-question test, and which one moves up first.
3. Guide me ONE step at a time through the playbook: the command, what I should see on the screen, and wait for me to say
   what showed up before moving on. Simple language, no skipping steps.
4. Nothing deleted outside the projetos folder. Nothing published or paid for without me saying yes.
5. At the end of each rung, check with me the playbook's "Done when" criterion.
```

## The three views

| View | Where |
|---|---|
| **Roadmap** (what to understand) | the [guide](https://inematds.github.io/saia-do-chat/guia/en/) and the [ladder](ESCADA.md) (in Portuguese) |
| **Playbook** (from zero to a scheduled agent) | [PLAYBOOK.md](PLAYBOOK.md) (in Portuguese) — commands, what appears on the screen and "done when" for each rung |
| **Kit** (ready to use) | [modelos/](modelos) — agent rules, Windows and Mac/Linux/VPS routine + [test](scripts/checar.sh) |

## How much it costs

The guide and the kit are free. You need a paid Claude or ChatGPT subscription; check the price on the official website. The kit doesn't use pay-per-use billing: the agent uses up your plan's limit. A server (VPS) is optional and paid separately.

- **🧠 AI:** Guides you in the chat, does the tasks in your folder and writes the report with the proof. Each run, including the scheduled one, uses up your plan's limit.
- **⚙️ Software, no AI:** Git, copying the templates, scheduling on your computer and the warning in `ALARME.txt`. None of this uses AI.

## What’s in the kit

This kit helps you take a task you repeat from the chat to an AI agent in a folder of yours, until it runs on its own on schedule and leaves an alarm if it fails. Here’s what you get:

**The main pieces**

- **[AL1 to AL5 ladder (in Portuguese)](ESCADA.md)**: shows the five steps and brings three questions to find out which one each of your tasks is on.
- **[Ready-made prompt to paste (in Portuguese)](PEDIDO.md)**: asks the AI in your chat to ask about your tasks, point out which one climbs first and guide you one step at a time.
- **[Agent rules (in Portuguese)](modelos/AGENTS.md)**: tells the agent what the task is, what proof it must deliver and what it can't do; you fill in the blanks.
- **[Routine for Windows](modelos/rotina.bat)**: calls the agent at the time you schedule and writes an alarm file if it exits with an error.
- **[Routine for Mac, Linux or server](modelos/rotina.sh)**: does the same on those systems and cuts off anything that runs past 30 minutes; on Mac, the cutoff needs an extra program.

**What comes with it**

- **[Step-by-step playbook (in Portuguese)](PLAYBOOK.md)**: guides you from the terminal (the command window) to the scheduled routine and tells you when each step is ready.
- **[Kit test](scripts/checar.sh)**: checks that the templates are complete and tests, with a fake agent, the alarm of the Mac and Linux routine.

---

## Technical setup

Prerequisites: Windows 10/11 (or Mac/Linux), Git, Node.js LTS and the agent (Claude Code or Codex) logged in with the subscription. The full step by step, with every command, is in [PLAYBOOK.md](PLAYBOOK.md) (in Portuguese).

| File | Purpose |
|---|---|
| `ESCADA.md` | the AL1–AL5 ladder and the 3-question test (the agent reads it) |
| `PEDIDO.md` | the request to paste into the chat or the agent |
| `PLAYBOOK.md` | from the empty terminal to the scheduled routine, rung by rung (based on OSWork's 17 steps) |
| `modelos/AGENTS.md` | agent rules: task, mandatory proof, safeguards |
| `modelos/rotina.bat` | AL5 routine on Windows (`schtasks`), writes `ALARME.txt` if it fails |
| `modelos/rotina.sh` | AL5 routine on Mac/Linux/VPS (cron), with a time limit and `ALARME.txt` |
| `scripts/checar.sh` | kit tests |
| `scripts/montar-guia.py` | builds `guia/<language>/index.html` from `guia/_corpo-<language>.html` |
| `scripts/embutir-shorts.py` | puts the Shorts published by yt-pub-x3 into the guide (run by the `continua` watcher) |

### Tests

```bash
bash scripts/checar.sh
```
23 tests: the templates exist and are complete; `rotina.sh` runs with a fake agent and writes the alarm when the agent fails, when `AGENTS.md` is missing, and does not write it when it succeeds.

## The process, start to finish

Who does it: 🧠 session with Nei · ⚙️ script/timer · 🤖 `claude -p`

1. 🧠 Nei's request (02/12/2026): 5 Shorts "Leave the chat and build your agents" (lives1, 3, 4, 6, 7) + a step-by-step project from the chat to the terminal, with OSWork as reference, published on INEMA.FTD and on the portal.
2. 🧠 Kit: `ESCADA.md`, `PLAYBOOK.md`, `modelos/`, `scripts/checar.sh` → `bash scripts/checar.sh` (23 ok).
3. 🧠 Guide images: `bash scripts/gera-imagens-guia.sh` (Codex `image_gen`); banners via the `projetos-landing-guia` skill (`gerar-banner.sh`, 6 = 2 styles × 3 languages); cover via `capa-inema`.
4. 🧠 Guide: write `guia/_corpo-pt.html` → translate with `inema-traduz` into `_corpo-en/es` → `python3 scripts/montar-guia.py pt|en|es`.
5. 🤖 Independent reviewer of the guide (runbook `revisor-independente.md`), score in `revisor-nota.py`.
6. 🧠 `git push` → GitHub Pages via Actions (`.github/workflows/pages.yml`).
7. 🧠 Portal (skill `atualiza-portal`) and topic on INEMA.FTD (skill `postar-telegram`).
8. 🧠 Shorts: scripts and hook in `~/projetos/output/explica-saia/` (`gerar_roteiros.py`, hook critic), images (`gera_imagens.sh`), avatars in the HeyGen studio (`avatares.sh`), tickets (`gerar_bilhetes.py`).
9. 🤖 `continua` watcher ("saia" queue): for each Short, downloads the avatar, renders, QA, yt-pub-x3 queue for the channel and the video on v3.
10. ⚙️ `continua` watcher item `saia-shorts-guia`: `python3 scripts/embutir-shorts.py` embeds each published Short into the guide (3 languages), commit + push; finishes when all 5 are there.

## Based on

- [OSWork](https://eventos.inema.pro/oswork/#comece): the 17 steps from the terminal to the agent, GitHub and VPS (full course: [OSWork v6.2](https://inematds.github.io/oswork-v62/)).
- [From chat to agent](https://inematds.github.io/do-chat-ao-agente-v72/) (in Portuguese): the 4-step program — [terminal](https://inematds.github.io/do-chat-ao-agente-terminal-v72/), [assistant with memory](https://inematds.github.io/do-chat-ao-agente-jarvis-v72/), [queues](https://inematds.github.io/do-chat-ao-agente-filas-v72/) and [social media on autopilot](https://inematds.github.io/do-chat-ao-agente-redes-v72/).
- The AL1–AL5 ladder from the [nivel-ia](https://inematds.github.io/nivel-ia/guia/) and [Escada 2028](https://inematds.github.io/futuro2028/guia/) kits.

Open and free content from [INEMA.CLUB](https://inema.club).
