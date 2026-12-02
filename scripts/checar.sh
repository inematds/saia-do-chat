#!/usr/bin/env bash
# Confere se os modelos do kit estão inteiros e se a rotina grava o alarme quando falha.
# Uso: bash scripts/checar.sh   (sai 0 se tudo passou)
set -u
cd "$(dirname "$0")/.."
ok=0; falha=0
t() { if eval "$2" >/dev/null 2>&1; then echo "ok    $1"; ok=$((ok+1)); else echo "FALHA $1"; falha=$((falha+1)); fi; }

for f in PLAYBOOK.md ESCADA.md PEDIDO.md modelos/AGENTS.md modelos/rotina.bat modelos/rotina.sh; do
  t "existe $f" "[ -s $f ]"
done
for s in "## Tarefa da rotina" "## Prova (obrigatória)" "## Travas" "Trabalhe só dentro desta pasta"; do
  t "AGENTS.md tem '$s'" "grep -qF '$s' modelos/AGENTS.md"
done
t "rotina.sh passa no bash -n" "bash -n modelos/rotina.sh"
t "rotina.bat pede a prova ao agente" "grep -q 'PEDIDO=.*relatorio.md com a prova' modelos/rotina.bat"
t "rotina.bat chama o Claude Code com call" "grep -q 'call claude -p \"%PEDIDO%\"' modelos/rotina.bat"
t "rotina.bat chama o Codex com call (sem call o .bat acabaria antes do alarme)" "grep -q 'call codex exec --full-auto \"%PEDIDO%\"' modelos/rotina.bat"
t "rotina.bat grava ALARME.txt" "grep -q 'ALARME.txt' modelos/rotina.bat"
t "rotina.bat confere o AGENTS.md antes de chamar o agente" "grep -q 'if not exist AGENTS.md goto alarme' modelos/rotina.bat"
t "rotina.bat sem acento (cmd)" "! grep -qP '[^\\x00-\\x7F]' modelos/rotina.bat"
clone=$(grep -n 'git clone https://github.com/inematds/saia-do-chat' PLAYBOOK.md | head -1 | cut -d: -f1)
copia=$(grep -nF 'saia-do-chat\modelos' PLAYBOOK.md | head -1 | cut -d: -f1)
t "PLAYBOOK baixa o kit (linha ${clone:-?}) antes de copiar dele (linha ${copia:-?})" "[ -n '$clone' ] && [ -n '$copia' ] && [ $clone -lt ${copia:-0} ]"
t "ESCADA.md tem os 5 degraus" "[ \$(grep -cE '^\| AL[1-5] ' ESCADA.md) -eq 5 ]"

# rotina.sh de verdade, com um agente falso: falha → ALARME.txt; sucesso → sem alarme
tmp=$(mktemp -d); mkdir -p "$tmp/bin" "$tmp/ag"; echo "# regras" > "$tmp/ag/AGENTS.md"
printf '#!/bin/sh\nexit 1\n' > "$tmp/bin/agfalha"; printf '#!/bin/sh\necho feito > relatorio.md\n' > "$tmp/bin/agok"
chmod +x "$tmp/bin/"*
PATH="$tmp/bin:$PATH" PASTA="$tmp/ag" AGENTE="agfalha" bash modelos/rotina.sh
t "rotina.sh: agente falhou → ALARME.txt" "grep -q FALHOU '$tmp/ag/ALARME.txt'"
rm -f "$tmp/ag/ALARME.txt"
PATH="$tmp/bin:$PATH" PASTA="$tmp/ag" AGENTE="agok" bash modelos/rotina.sh
t "rotina.sh: agente ok → relatorio.md e sem alarme" "[ -s '$tmp/ag/relatorio.md' ] && [ ! -e '$tmp/ag/ALARME.txt' ]"
rm -f "$tmp/ag/relatorio.md"; mkdir -p "$tmp/home/.local/bin"; cp "$tmp/bin/agok" "$tmp/home/.local/bin/agok"
env -i HOME="$tmp/home" PATH="/usr/bin:/bin" PASTA="$tmp/ag" AGENTE="agok" bash modelos/rotina.sh
t "rotina.sh no PATH mínimo do cron acha o agente em ~/.local/bin" "[ -s '$tmp/ag/relatorio.md' ] && [ ! -e '$tmp/ag/ALARME.txt' ]"
rm -f "$tmp/ag/AGENTS.md"
PATH="$tmp/bin:$PATH" PASTA="$tmp/ag" AGENTE="agok" bash modelos/rotina.sh
t "rotina.sh: sem AGENTS.md → ALARME.txt" "grep -q 'sem AGENTS.md' '$tmp/ag/ALARME.txt'"
rm -rf "$tmp"

echo "---- $ok ok, $falha falha(s)"
[ $falha -eq 0 ]
