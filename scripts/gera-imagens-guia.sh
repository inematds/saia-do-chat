#!/bin/bash
# Imagens do guia (Codex image_gen, assinatura), 3:2 sem texto. Saída: guia/assets/<nome>.jpg (~760/1200 px)
cd "$(dirname "$0")/.."
ESTILO="Fotografia publicitária de impacto, horizontal 3:2, herói nítido, luz de estúdio com contraluz, cores vivas e frias (azul, ciano), amarelo só como acento; nunca banho âmbar ou sépia. Rostos realistas, nunca cartoon. Robôs no estilo Tesla Optimus. SEM NENHUM TEXTO, letra, logotipo ou marca d'água."
declare -A P=(
 [quem-escritorio]="Profissional de escritório de 40 anos na mesa, cansado, com o navegador aberto numa janela de chat de IA, copiando e colando entre o chat e uma planilha; pilhas de papel; ao fundo, pela parede de vidro, uma sala onde robôs e telas de terminal trabalham sozinhos."
 [quem-iniciante]="Jovem de 22 anos em casa à noite, decidido, abrindo pela primeira vez uma janela preta de terminal no notebook, uma pasta 'projetos' aberta ao lado; luz da tela no rosto; sensação de começo."
 [quem-tecnico]="Desenvolvedor de 30 anos com dois monitores: num, um agente de IA trabalhando sozinho num terminal com linhas passando; no outro, uma lista de verificação com marcas verdes; ele toma café, relaxado, conferindo."
 [q-mercado]="Uma estrada dividida à noite vista de cima: à esquerda, pessoas paradas dentro de bolhas de conversa de vidro, luz vermelha; à direita, pessoas com notebooks de terminal subindo uma escada de néon com robôs, luz ciano, em direção a uma cidade iluminada."
 [q-programar]="Mãos de uma pessoa de 50 anos digitando com cuidado num teclado, tela preta de terminal com poucas linhas grandes, um papel ao lado com seis anotações à mão; luz quente de luminária com acento azul da tela; calma e confiança."
 [q-estrago]="Uma pasta de arquivos holográfica dentro de uma redoma de vidro transparente, um robô Optimus trabalhando dentro dela organizando documentos; fora da redoma, o resto do computador intacto; um botão grande de 'voltar no tempo' em forma de relógio azul flutuando ao lado (sem texto)."
)
gera(){ k=$1; out=guia/assets/$k.jpg; [ -s $out ] && { echo "$k já existe"; return; }
  d=$(mktemp -d)
  (cd $d && timeout 900 codex exec --skip-git-repo-check --dangerously-bypass-approvals-and-sandbox "Use sua ferramenta de geração de imagem (image_gen) para criar UMA imagem horizontal 3:2 e salve como arte.png neste diretório. Não crie nem edite nenhum outro arquivo.
Cena: ${P[$k]}
Estilo: $ESTILO
Ao terminar, responda só com o caminho do arquivo." < /dev/null > $d.log 2>&1)
  if [ -s $d/arte.png ]; then w=760; [[ $k == q-* ]] && w=1200; ffmpeg -loglevel error -y -i $d/arte.png -vf scale=$w:-2 -q:v 4 $out && echo "$k OK"; else echo "$k FALHOU $(tail -c 200 $d.log)"; fi; rm -rf $d; }
[ $# -eq 0 ] && set -- "${!P[@]}"
for k in "$@"; do gera $k & done; wait; echo FIM_GUIA_IMG
