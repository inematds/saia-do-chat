#!/usr/bin/env bash
# Rotina do agente (AL5) - Mac, Linux ou VPS. Agende com o cron:
#   ( crontab -l 2>/dev/null; echo "0 8 * * * $HOME/projetos/meu-agente/rotina.sh" ) | crontab -
# Troque o agente: AGENTE="codex exec --full-auto"
PASTA="${PASTA:-$HOME/projetos/meu-agente}"
AGENTE="${AGENTE:-claude -p}"
PEDIDO="Leia o AGENTS.md e faça a Tarefa da rotina. No fim, escreva o relatorio.md com a prova."
LIMITE="${LIMITE:-30m}"
# O cron roda com PATH mínimo: inclua onde o Claude Code, o npm e o Homebrew instalam.
export PATH="$HOME/.local/bin:$HOME/.npm-global/bin:/usr/local/bin:/opt/homebrew/bin:$PATH"
# Tempo máximo: timeout (Linux) ou gtimeout (Mac, brew install coreutils); sem nenhum, roda sem corte.
if command -v timeout >/dev/null 2>&1; then CORTE="timeout $LIMITE"
elif command -v gtimeout >/dev/null 2>&1; then CORTE="gtimeout $LIMITE"
else CORTE=""; fi

alarme() { echo "$(date '+%F %T') FALHOU: $1 (veja rotina.log)" >> "$PASTA/ALARME.txt"; exit 1; }

cd "$PASTA" || alarme "pasta $PASTA não existe"
[ -f AGENTS.md ] || alarme "sem AGENTS.md"
echo "===== $(date '+%F %T')" >> rotina.log
if [ "$AGENTE" = "claude -p" ]; then
  $CORTE claude -p "$PEDIDO" --permission-mode acceptEdits >> rotina.log 2>&1 || alarme "agente saiu com erro ou passou de $LIMITE"
else
  $CORTE $AGENTE "$PEDIDO" >> rotina.log 2>&1 || alarme "agente saiu com erro ou passou de $LIMITE"
fi
