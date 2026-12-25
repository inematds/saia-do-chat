# Sal del chat — construye tus agentes

[![Sal del chat](guia/assets/banner-es.jpg)](https://inematds.github.io/saia-do-chat/guia/es/)

**🇧🇷 [Português](README.md) · 🇺🇸 [English](README.en.md) · 🇪🇸 [Español](README.es.md)**

## Qué es

Un kit gratuito de INEMA para quienes usan la IA solo en el chat y quieren tener agentes trabajando por ellos. Muestra la escalera AL1–AL5 (en qué peldaño está cada una de tus tareas) y te lleva, en tres saltos, del chat a un agente que trabaja en una carpeta tuya, luego con reglas y prueba, y por último a una rutina programada que solo te avisa si algo sale mal. El camino es el de OSWork, curso y kit gratuito de INEMA.CLUB. Necesitas un computador y la suscripción de Claude o de ChatGPT.

## 📖 Guía

Guía completa (landing + paso a paso, sin comandos): **https://inematds.github.io/saia-do-chat/guia/es/**

🎬 Videos: los 5 Shorts "Sal del chat" se incorporan a la guía apenas se publican.

## Empieza pegando este pedido en el chat que ya usas

```text
Quiero salir del chat y construir mi primer agente de IA, un peldaño a la vez.
Usa como hoja de ruta el playbook público https://github.com/inematds/saia-do-chat/blob/main/PLAYBOOK.md
y la escalera https://github.com/inematds/saia-do-chat/blob/main/ESCADA.md (AL1 a AL5).
Si no puedes abrir los enlaces, dímelo y pego el contenido aquí.

1. Primero pregúntame: qué computador uso (Windows, Mac o Linux), qué suscripción tengo
   (Claude o ChatGPT) y cuáles son las 3 tareas que más repito en el trabajo.
2. Dime en qué peldaño está hoy cada tarea, con la prueba de las 3 preguntas, y cuál de ellas sube primero.
3. Guíame UN paso a la vez del playbook: el comando, lo que debo ver en pantalla, y espera a que yo diga
   qué apareció antes de seguir. Lenguaje simple, sin saltarte ningún paso.
4. Nada de borrar fuera de la carpeta projetos. Nada de publicar ni pagar sin que yo diga que sí.
5. Al final de cada peldaño, confirma conmigo el criterio "Listo cuando" del playbook.
```

## Las tres visiones

| Visión | Dónde |
|---|---|
| **Roadmap** (qué entender) | la [guía](https://inematds.github.io/saia-do-chat/guia/es/) y la [escalera](ESCADA.md) (en portugués) |
| **Playbook** (de cero al agente programado) | [PLAYBOOK.md](PLAYBOOK.md) (en portugués) — comandos, qué aparece en pantalla y "listo cuando" de cada peldaño |
| **Kit** (listo para usar) | [modelos/](modelos) — reglas del agente, rutina de Windows y de Mac/Linux/VPS + [prueba](scripts/checar.sh) |

## Cuánto cuesta

La guía y el kit son gratis. Necesitas tener la suscripción de pago de Claude o de ChatGPT; revisa el precio en el sitio oficial. El kit no usa cobro por uso: el agente gasta el límite de tu plan. El servidor (VPS) es opcional y se paga aparte.

- **🧠 IA:** Te guía en el chat, hace las tareas en tu carpeta y escribe el informe con la prueba. Cada corrida, incluida la programada, gasta el límite de tu plan.
- **⚙️ Programa, sin IA:** Git, copia de los modelos, programación en la computadora y el aviso en `ALARME.txt`. Nada de esto gasta IA.

## Qué incluye el kit

Este kit te ayuda a llevar una tarea que repites del chat a un agente de IA en tu carpeta, hasta que corra sola en el horario y deje una alarma si falla. Para eso, recibes lo siguiente:

**Las piezas principales**

- **[Escalera AL1 a AL5 (en portugués)](ESCADA.md)**: muestra los cinco escalones y trae tres preguntas para encontrar en cuál de ellos está cada tarea tuya.
- **[Pedido listo para pegar (en portugués)](PEDIDO.md)**: le pide a la IA de tu chat que te pregunte por tus tareas, señale cuál sube primero y te guíe un paso a la vez.
- **[Reglas del agente (en portugués)](modelos/AGENTS.md)**: le dice al agente cuál es la tarea, qué prueba debe entregar y qué no puede hacer; tú completas los espacios.
- **[Rutina para Windows](modelos/rotina.bat)**: llama al agente en el horario que programes y guarda un archivo de alarma si termina con error.
- **[Rutina para Mac, Linux o servidor](modelos/rotina.sh)**: hace lo mismo en esos sistemas y corta lo que pasa de 30 minutos; en Mac, el corte requiere un programa extra.

**Lo que viene incluido**

- **[Playbook paso a paso (en portugués)](PLAYBOOK.md)**: te guía de la terminal (la ventana de comandos) a la rutina programada y te dice cuándo está listo cada escalón.
- **[Prueba del kit](scripts/checar.sh)**: revisa si los modelos están completos y prueba, con un agente falso, la alarma de la rutina de Mac y Linux.

---

## Instalación técnica

Requisitos: Windows 10/11 (o Mac/Linux), Git, Node.js LTS y el agente (Claude Code o Codex) con sesión iniciada con la suscripción. El paso a paso completo, con cada comando, está en el [PLAYBOOK.md](PLAYBOOK.md) (en portugués).

| Archivo | Para qué |
|---|---|
| `ESCADA.md` | la escalera AL1–AL5 y la prueba de las 3 preguntas (el agente la lee) |
| `PEDIDO.md` | el pedido para pegar en el chat o en el agente |
| `PLAYBOOK.md` | del terminal vacío a la rutina programada, por peldaño (base: los 17 pasos de OSWork) |
| `modelos/AGENTS.md` | reglas del agente: tarea, prueba obligatoria, límites |
| `modelos/rotina.bat` | rutina AL5 en Windows (`schtasks`), graba `ALARME.txt` si falla |
| `modelos/rotina.sh` | rutina AL5 en Mac/Linux/VPS (cron), con tiempo máximo y `ALARME.txt` |
| `scripts/checar.sh` | pruebas del kit |
| `scripts/montar-guia.py` | arma `guia/<idioma>/index.html` a partir de `guia/_corpo-<idioma>.html` |
| `scripts/embutir-shorts.py` | incorpora a la guía los Shorts publicados por yt-pub-x3 (ejecutado por el vigía `continua`) |

### Pruebas

```bash
bash scripts/checar.sh
```
23 pruebas: los modelos existen y están completos; `rotina.sh` se ejecuta con un agente falso y graba la alarma cuando el agente falla o cuando falta el `AGENTS.md`, y no la graba cuando todo sale bien.

## El proceso, de principio a fin

Quién lo hace: 🧠 sesión con Nei · ⚙️ script/timer · 🤖 `claude -p`

1. 🧠 Pedido de Nei (02/12/2026): 5 Shorts "Sal del chat y construye tus agentes" (lives1, 3, 4, 6, 7) + proyecto paso a paso del chat al terminal, con OSWork como referencia, publicado en INEMA.FTD y en el portal.
2. 🧠 Kit: `ESCADA.md`, `PLAYBOOK.md`, `modelos/`, `scripts/checar.sh` → `bash scripts/checar.sh` (23 ok).
3. 🧠 Imágenes de la guía: `bash scripts/gera-imagens-guia.sh` (Codex `image_gen`); banners con la skill `projetos-landing-guia` (`gerar-banner.sh`, 6 = 2 estilos × 3 idiomas); portada con `capa-inema`.
4. 🧠 Guía: escribir `guia/_corpo-pt.html` → traducir con `inema-traduz` a `_corpo-en/es` → `python3 scripts/montar-guia.py pt|en|es`.
5. 🤖 Revisor independiente de la guía (runbook `revisor-independente.md`), nota en `revisor-nota.py`.
6. 🧠 `git push` → GitHub Pages por Actions (`.github/workflows/pages.yml`).
7. 🧠 Portal (skill `atualiza-portal`) y tema en INEMA.FTD (skill `postar-telegram`).
8. 🧠 Shorts: guiones y gancho en `~/projetos/output/explica-saia/` (`gerar_roteiros.py`, crítico de gancho), imágenes (`gera_imagens.sh`), avatares en el estudio HeyGen (`avatares.sh`), notas (`gerar_bilhetes.py`).
9. 🤖 Vigía `continua` (cola "saia"): para cada Short, descarga el avatar, renderiza, QA, cola de yt-pub-x3 del canal y el video en el v3.
10. ⚙️ Vigía `continua` ítem `saia-shorts-guia`: `python3 scripts/embutir-shorts.py` incorpora cada Short publicado a la guía (3 idiomas), commit + push; termina cuando los 5 están allí.

## Basado en

- [OSWork](https://eventos.inema.pro/oswork/#comece): los 17 pasos del terminal al agente, GitHub y VPS (curso completo: [OSWork v6.2](https://inematds.github.io/oswork-v62/)).
- [Del chat al agente](https://inematds.github.io/do-chat-ao-agente-v72/) (en portugués): la formación en 4 escalones — [terminal](https://inematds.github.io/do-chat-ao-agente-terminal-v72/), [asistente con memoria](https://inematds.github.io/do-chat-ao-agente-jarvis-v72/), [colas](https://inematds.github.io/do-chat-ao-agente-filas-v72/) y [redes en automático](https://inematds.github.io/do-chat-ao-agente-redes-v72/).
- La escalera AL1–AL5 de los kits [nivel-ia](https://inematds.github.io/nivel-ia/guia/) y [Escada 2028](https://inematds.github.io/futuro2028/guia/).

Contenido abierto y gratuito de [INEMA.CLUB](https://inema.club).
