# Regras do meu agente

Leia este arquivo inteiro antes de qualquer tarefa. Ele vale para o Claude Code e para o Codex.

## Quem sou e o que esta pasta é
- Esta pasta é o meu agente: <descreva em uma linha para que ele serve>.
- Trabalhe só dentro desta pasta. Nunca apague nada fora dela.

## Tarefa da rotina
- O que entra: <ex.: os arquivos novos em entrada/>
- O que sai: <ex.: um resumo de 10 linhas em saida/AAAA-MM-DD.md>
- Onde salvar: <pasta>
- Feito quando: <critério que dá para conferir>

## Prova (obrigatória)
- No fim de toda tarefa, escreva ou atualize `relatorio.md` com: data e hora, o que fez, os arquivos que mudou
  e a PROVA (ex.: quantos itens processou, a 1ª linha de cada arquivo novo).
- A prova sai da leitura dos arquivos (contar itens, citar linhas); na rotina agendada o agente não roda comandos de terminal.
- Nunca diga "feito" sem a prova. Se não conseguiu, escreva "FALHOU: <motivo>" no relatório.

## Travas
- Não apague arquivos; mova para `lixeira/` se precisar.
- Não envie e-mail, não publique, não pague nada sem eu aprovar no chat.
- Dúvida que muda o resultado: pare e escreva a pergunta no relatório.
