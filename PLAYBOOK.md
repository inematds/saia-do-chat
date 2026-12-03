# Playbook — Saia do chat: do chat ao seu primeiro agente agendado

Da pasta vazia ao agente trabalhando sozinho, degrau por degrau (AL2 → AL5). Base: os 17 passos do
[OSWork](https://eventos.inema.pro/oswork/#comece) (curso e kit grátis do INEMA.CLUB). Aqui eles estão
organizados pela escada, e acrescentamos o que o OSWork não cobre: as regras com prova (AL4) e a rotina
agendada com alarme (AL5).

Sistema testado: Windows 10/11 com `cmd`. No Mac ou Linux, troque como na tabela do passo 4.
Assinatura: plano pago de entrada do Claude (Pro) ou do ChatGPT (Plus). Nada aqui usa API paga por uso.

```
saia-do-chat/                      (este kit)
├── ESCADA.md                      a escada AL1–AL5 e o teste das 3 perguntas
├── PEDIDO.md                      o pedido para colar no chat ou no agente
├── modelos/
│   ├── AGENTS.md                  regras do seu agente (copie para a pasta do projeto)
│   ├── rotina.bat                 rotina do Windows (AL5)
│   └── rotina.sh                  rotina do Mac/Linux/VPS (AL5)
└── scripts/checar.sh              confere se os modelos estão inteiros
```

```mermaid
flowchart LR
  A[AL2 · chat<br>você copia e cola] --> B[AL3 · agente na pasta<br>ele faz, você aprova]
  B --> C[AL4 · AGENTS.md + prova<br>você só confere]
  C --> D[AL5 · rotina agendada<br>ele cuida e chama você]
```

---

## Degrau AL2 → AL3: tire o trabalho do chat e ponha numa pasta

No chat você é o cano: copia a resposta e cola no seu arquivo. No terminal, o agente lê e escreve
direto na pasta. São os passos 1 a 7 do OSWork.

**1. Abra o terminal.** Tecla Windows, digite `cmd`, Enter. Você vê `C:\Users\SeuNome>`.

**2. Crie a pasta de projetos e a do seu primeiro agente.**
```bat
cd %USERPROFILE%
mkdir projetos
cd projetos
mkdir meu-agente
cd meu-agente
```

**3. Veja no Windows onde tudo mora.**
```bat
explorer .
```
O terminal e o Explorador mostram o mesmo lugar.

**4. Os 6 comandos para andar.**

| Windows (`cmd`) | Mac / Linux / VPS | Para quê |
|---|---|---|
| `dir` | `ls` | lista a pasta |
| `cd nome` / `cd ..` | igual | entra / sobe |
| `mkdir nome` | igual | cria pasta |
| `explorer .` | `open .` (Mac) | abre no gerenciador |
| `cls` | `clear` | limpa a tela |

**5. Instale Git e Node (uma vez).** Feche e abra o `cmd` depois.
```bat
winget install --id Git.Git -e
winget install --id OpenJS.NodeJS.LTS -e
```

Se aparecer "winget não é reconhecido", instale o **Instalador de Aplicativo** pela Microsoft Store e tente de novo.

**5b. Diga ao Git quem você é e baixe este kit** (uma vez). Use o seu nome e o seu e-mail.
```bat
git config --global user.name "Seu Nome"
git config --global user.email "voce@email.com"
cd %USERPROFILE%\projetos
git clone https://github.com/inematds/saia-do-chat.git
```
Agora existe `projetos\saia-do-chat`, com os modelos que os próximos passos copiam.

**6. Instale o agente** (um dos dois, ou os dois). Depois, **feche o cmd e abra de novo** (o comando novo só
aparece numa janela nova). Na primeira vez ele pede o login da sua assinatura.
```bat
curl -fsSL https://claude.ai/install.cmd -o install.cmd && install.cmd && del install.cmd
npm install -g @openai/codex
```
Se, no cmd novo, aparecer "claude não é reconhecido", rode `setx PATH "%PATH%;%USERPROFILE%\.local\bin"`, feche e abra o cmd de novo.
O Codex no Windows pode pedir o WSL (o Linux dentro do Windows); se pedir e você não quiser, fique com o Claude Code.

**7. Leve a escada para a pasta e chame o agente DENTRO dela.** Ele só enxerga a pasta em que você está.
```bat
cd %USERPROFILE%\projetos\meu-agente
copy ..\saia-do-chat\ESCADA.md .
claude
```
(ou `codex`). Peça: *"Crie um arquivo tarefas.md com as 5 tarefas que eu mais repito no trabalho e,
para cada uma, em que degrau da escada (ESCADA.md) ela está hoje."* Saia com `/exit`.

✅ **Pronto no AL3 quando:** o arquivo novo aparece no `dir` e no Explorador, e você aprovou o que ele fez.

---

## Degrau AL3 → AL4: regras escritas e prova de cada entrega

No AL3 você lê tudo o que o agente faz. Para só conferir, ele precisa de regras fixas e tem de
provar o que fez. Isso fica num arquivo que ele lê sozinho a cada vez: o `AGENTS.md`
(o Claude Code lê `CLAUDE.md`; o modelo manda ler o `AGENTS.md` também).

**8. Copie o modelo de regras para a pasta do agente** (o kit foi baixado no passo 5b):
```bat
cd %USERPROFILE%\projetos\meu-agente
copy ..\saia-do-chat\modelos\AGENTS.md AGENTS.md
echo Leia e siga o AGENTS.md desta pasta.> CLAUDE.md
```
O `CLAUDE.md` só aponta para o `AGENTS.md`: as regras ficam num lugar só.

**9. Escolha UMA tarefa repetida** do `tarefas.md` e descreva no `AGENTS.md`, seção "Tarefa da rotina":
o que entra, o que sai, onde salvar, e como provar (ex.: "contar as linhas", "abrir o arquivo e citar a 1ª linha").
Para editar: `notepad AGENTS.md`, ou chame `claude` e peça "preencha a seção Tarefa da rotina do AGENTS.md comigo".

**10. Guarde versões com o Git** (é o seu "desfazer"; o nome e o e-mail foram configurados no passo 5b):
```bat
git init
git add .
git commit -m "primeira versão das regras"
```

**11. Rode a tarefa três vezes, no modo sem conversa** (o agente faz e sai), e veja só o `relatorio.md`:
```bat
cd %USERPROFILE%\projetos\meu-agente
claude -p "Leia o AGENTS.md e execute a Tarefa da rotina. Escreva o relatorio.md com a prova." --permission-mode acceptEdits
type relatorio.md
```
Com o Codex: `codex exec --full-auto "Leia o AGENTS.md e execute a Tarefa da rotina. Escreva o relatorio.md com a prova."`
Se nas três você só conferiu e não precisou refazer, a tarefa está no AL4. Depois de cada rodada boa: `git add .` e `git commit -m "rodada ok"`.

✅ **Pronto no AL4 quando:** três rodadas seguidas sem você corrigir nada grande, cada uma com prova no relatório.

---

## Degrau AL4 → AL5: a rotina roda sozinha e chama você só se der errado

**12. Escolha a tarefa que passou no AL4.** Só ela sobe. Tarefa de cliente, dinheiro ou publicação fica no AL4.

**13. Copie a rotina e agende** (Windows, todo dia às 8h):
```bat
cd %USERPROFILE%\projetos\meu-agente
copy ..\saia-do-chat\modelos\rotina.bat rotina.bat
schtasks /create /tn "MeuAgente" /tr "%USERPROFILE%\projetos\meu-agente\rotina.bat" /sc daily /st 08:00
```
**Usa o Codex (assinatura do ChatGPT)?** Antes do `schtasks`, abra a rotina (`notepad rotina.bat`) e troque
`set "AGENTE=claude"` por `set "AGENTE=codex"`. Salve.
Para rodar agora e testar: `schtasks /run /tn "MeuAgente"`. Para apagar: `schtasks /delete /tn "MeuAgente" /f`.
Se o seu nome de usuário do Windows tiver espaço, use `/tr "\"%USERPROFILE%\projetos\meu-agente\rotina.bat\""`.
No padrão, a tarefa roda quando você está com a sessão do Windows aberta.

**Tempo máximo (Windows):** abra o Agendador de Tarefas (tecla Windows, "Agendador de Tarefas"), clique duas vezes em
"MeuAgente", aba **Configurações**, marque **"Interromper a tarefa se ela for executada por mais de"** e escolha 30 minutos.
No Linux/VPS, o `rotina.sh` já corta em 30 minutos e grava o alarme. No Mac, o corte precisa do `gtimeout` (`brew install coreutils`); sem ele a rotina roda sem tempo máximo.

No Mac, Linux ou numa VPS (passos 14 a 17 do OSWork levam o projeto para a VPS):
```bash
cp ~/projetos/saia-do-chat/modelos/rotina.sh ~/projetos/meu-agente/rotina.sh
chmod +x ~/projetos/meu-agente/rotina.sh
( crontab -l 2>/dev/null; echo "0 8 * * * $HOME/projetos/meu-agente/rotina.sh" ) | crontab -
```

**14. O alarme.** As duas rotinas gravam `ALARME.txt` quando falta o `AGENTS.md` ou o agente sai com erro; o `rotina.sh`
também quando passa do tempo (no Windows, o Agendador interrompe a tarefa e marca a falha no histórico dele).
Olhe esse arquivo (ou peça ao agente, no chat do dia, para avisar no Telegram, o que o OSWork mostra no
módulo de Telegram). Sem alarme, não é AL5: é torcer.

✅ **Pronto no AL5 quando:** a rotina rodou sozinha 7 dias, você só leu o `relatorio.md`, e o `ALARME.txt`
apareceu quando você forçou um erro:
```bat
cd %USERPROFILE%\projetos\meu-agente
ren AGENTS.md AGENTS.off
schtasks /run /tn "MeuAgente"
type ALARME.txt
ren AGENTS.off AGENTS.md
```
(espere uns segundos antes do `type`; deve aparecer "FALHOU: sem AGENTS.md").

---

## Testes do kit

```bash
bash scripts/checar.sh
```
Confere: os modelos existem, o `AGENTS.md` tem as 4 seções obrigatórias, o `rotina.sh` passa no `bash -n`
e grava o alarme, o `rotina.bat` chama o agente com prova e grava o alarme.

## Próximos degraus (outros kits grátis do INEMA)

- OSWork completo (8 módulos, 49 aulas): https://inematds.github.io/oswork-v62/
- Formação Do chat ao agente (terminal, assistente com memória, filas, redes): https://inematds.github.io/do-chat-ao-agente-v72/
- Exercícios do chat ao criador de agentes: https://github.com/inematds/jornada-agentes
- Medir o seu nível real nos registros do Claude/Codex: https://inematds.github.io/nivel-ia/guia/
- Esperar trabalho longo sem ficar na tela: https://inematds.github.io/espera-sem-voce/guia/
