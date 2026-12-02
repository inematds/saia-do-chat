@echo off
rem Rotina do agente (AL5) - Windows. Agende com (veja o PLAYBOOK, passo 13):
rem   schtasks /create /tn "MeuAgente" /tr "%USERPROFILE%\projetos\meu-agente\rotina.bat" /sc daily /st 08:00
rem Tempo maximo: no Agendador de Tarefas, aba Configuracoes, "Interromper a tarefa se ela for executada por mais de" 30 minutos.
rem Qual agente: claude (Claude Code, assinatura do Claude) ou codex (Codex, assinatura do ChatGPT).
set "AGENTE=claude"
set "PASTA=%USERPROFILE%\projetos\meu-agente"
set "PEDIDO=Leia o AGENTS.md e execute a Tarefa da rotina. No fim, escreva o relatorio.md com a prova."
set "MOTIVO=pasta %PASTA% nao existe"
cd /d "%PASTA%" || goto alarme
set "MOTIVO=sem AGENTS.md"
if not exist AGENTS.md goto alarme
echo ===== %date% %time% >> rotina.log
if /i "%AGENTE%"=="codex" (
  call codex exec --full-auto "%PEDIDO%" >> rotina.log 2>&1
) else (
  call claude -p "%PEDIDO%" --permission-mode acceptEdits >> rotina.log 2>&1
)
if errorlevel 1 (
  set "MOTIVO=agente %AGENTE% saiu com erro"
  goto alarme
)
exit /b 0
:alarme
echo %date% %time% FALHOU: %MOTIVO% (veja rotina.log) >> "%USERPROFILE%\projetos\meu-agente\ALARME.txt"
exit /b 1
