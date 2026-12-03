#!/bin/bash
# 02/12/2026: escada AL1–AL5 do guia, 16:9, uma por idioma (Codex image_gen, assinatura).
# Nei: "os al1... al5 ficam poluídos, não combinam com a imagem" → rótulo pequeno gravado no próprio degrau,
# no estilo da cena, e cada degrau com a sua gente (o chat no AL2, terminal no AL3, robôs no AL5).
# Uso: CODEX_HOME=~/.codex-2 bash scripts/gera-escada.sh [pt en es]   → guia/assets/escada[-en|-es].jpg
cd "$(dirname "$0")/.."
declare -A R=(
 [pt]="'AL1 MANUAL', 'AL2 O CHAT', 'AL3 AGENTE NA PASTA', 'AL4 REGRAS E PROVA', 'AL5 ROTINA COM ALARME'"
 [en]="'AL1 MANUAL', 'AL2 THE CHAT', 'AL3 AGENT IN A FOLDER', 'AL4 RULES AND PROOF', 'AL5 ROUTINE WITH ALARM'"
 [es]="'AL1 MANUAL', 'AL2 EL CHAT', 'AL3 AGENTE EN LA CARPETA', 'AL4 REGLAS Y PRUEBA', 'AL5 RUTINA CON ALARMA'"
)
gera() {
  L=$1; suf=""; [ "$L" != pt ] && suf="-$L"
  d=$(mktemp -d)
  prompt="Use sua ferramenta de geração de imagem (image_gen) para criar UMA imagem e salve como arte.png neste diretório. Não crie nem edite nenhum outro arquivo.
Cena: horizontal 16:9 (1920x1080). Uma grande escadaria de concreto escuro vista de lado, em diagonal, subindo da esquerda (embaixo) para a direita (em cima), com CINCO degraus largos como plataformas. Cada plataforma tem a sua cena: degrau 1, uma pessoa sozinha cercada de papéis e planilhas, cansada; degrau 2, uma multidão parada olhando o celular, presa dentro de balões de conversa de vidro (o chat); degrau 3, uma pessoa num notebook com tela preta de terminal e um pequeno robô ao lado; degrau 4, a pessoa só conferindo uma prancheta com marcas verdes enquanto o robô trabalha; degrau 5, no alto, robôs humanoides trabalhando sozinhos sob um relógio e uma luz de alarme apagada, e a pessoa indo embora tranquila.
Rótulos: na face frontal (espelho) de cada degrau, gravado como uma fina linha de luz de néon embutida no concreto, discreto e da mesma largura do degrau, o texto EXATO, de baixo para cima: ${R[$L]}. Letras finas, sans-serif, tamanho médio (legível, mas sem placas, sem caixas, sem molduras, sem ícones). Cores do néon em gradiente pelos degraus: vermelho, laranja, amarelo #FACC15, verde, ciano. Nenhum outro texto na imagem.
Estilo: fotografia cinematográfica hiper-realista, luz neutra de estúdio com contraluz (sem tom amarelado), fundo escuro limpo, a escada é o assunto e ocupa a imagem toda; robôs humanoides realistas brancos e grafite no estilo Tesla Optimus; rostos realistas. Sem logotipos nem marca d'água.
Ao terminar, responda só com o caminho do arquivo e o tamanho em pixels."
  (cd $d && timeout 900 codex exec --skip-git-repo-check --dangerously-bypass-approvals-and-sandbox "$prompt" < /dev/null > $d.log 2>&1)
  if [ -s $d/arte.png ]; then ffmpeg -loglevel error -y -i $d/arte.png -vf scale=1400:-1 -q:v 3 guia/assets/escada$suf.jpg; echo "$L OK"; else echo "$L FALHOU: $(tail -c 300 $d.log)"; fi
  rm -rf $d
}
[ $# -eq 0 ] && set -- pt en es
for L in "$@"; do gera $L & done; wait
