<div align="center">

# VEYLO

**Um player de mídia moderno, construído sobre o motor do VLC.**

[![Licença: GPL v2+](https://img.shields.io/badge/licen%C3%A7a-GPL--2.0--or--later-blue.svg)](LICENSE)
![Status: alfa](https://img.shields.io/badge/status-alfa-orange.svg)
![Plataforma: Linux](https://img.shields.io/badge/plataforma-Linux-lightgrey.svg)

</div>

<p align="center"><a href="README.md">English</a> · <b>Português (Brasil)</b></p>

---

> ⚠️ **Alfa.** Já dá para experimentar o VEYLO, mas espere bugs, e muita coisa
> ainda muda a todo momento.

## Baixar

Pegue o `VEYLO.flatpak` na [primeira alfa](https://github.com/Alexandreet/VEYLO/releases/tag/v0.1.0-alpha1) e, na pasta onde você o salvou,
rode:

```bash
flatpak remote-add --user --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak install --user ./VEYLO.flatpak
flatpak run io.github.alexandreet.veylo
```

A alfa ainda não se atualiza sozinha: para passar para uma mais nova, baixe e
instale por cima. Achou um bug? [Abra uma issue](https://github.com/Alexandreet/VEYLO/issues).

## O que é

O VEYLO é um player de vídeo e música de código aberto que repensa a interface do
VLC sem abrir mão do que o VLC faz de melhor: tocar praticamente qualquer coisa.

A reprodução continua nas mãos do motor do VLC (libVLC). O que muda é tudo o que
você vê e toca: uma interface escura e limpa, com cor de destaque configurável,
controles mais fáceis de achar e a biblioteca dentro do próprio player, para você
nunca precisar sair do vídeo.

O VEYLO **não é um produto oficial do VideoLAN** nem tem ligação com o projeto VLC.

## O que o VEYLO traz a mais que o VLC

Tudo abaixo já está no código atual e funcionando. A reprodução continua no motor
do VLC, com algumas correções nossas.

### Visual novo, a partir de um design comunitário no Figma

- **Tema escuro, claro ou do sistema**, com **9 cores de destaque** que mudam a
  interface inteira na hora, sem reiniciar.
- **O logo do VEYLO acompanha a cor de destaque**, inclusive nos ícones da
  janela, da barra de tarefas e da bandeja do sistema.
- **Fonte Inter** em toda a interface e **ícones novos** tirados do design do
  Figma.
- **Menus nas cores do tema** (sem o estilo azul do sistema), mostrando o
  atalho de teclado ao lado de cada ação.

<p align="center"><img src="docs/img/fase7-logo-cor.png" width="720" alt="Temas e cores de destaque"></p>

### Player

- **Barra de progresso grossa**, com o tempo dos dois lados, trilho contínuo em
  vídeos com capítulos (cada capítulo vira uma marca fina) e **miniaturas do
  vídeo** acima do tempo ao passar o mouse (arquivos locais; dá para desligar).
- **Barra de controles numa linha só:** anterior / play / próximo, tempo,
  volume até 200%, atalhos para efeitos, legendas e velocidade, e tela cheia.
- **Barra superior simples**, com o título da mídia no centro e um botão
  **Library** para abrir seus vídeos e músicas sem sair do vídeo.

<p align="center"><img src="docs/img/fase8-miniaturas-barra.png" width="720" alt="Miniatura na barra de progresso"></p>

### Barra lateral com abas

Um trilho à esquerda do player com quatro abas, para não precisar caçar opções
em menus e janelas:

- **Legendas:** escolher a faixa, abrir arquivo de legenda, atraso da legenda
  principal e da secundária, velocidade da legenda e **aparência** (tamanho,
  cor, contorno e fundo). Se você quiser, ela também vale para legendas ASS/SSA
  e para **legendas em imagem**, como as PGS de Blu-ray, comuns em arquivos MKV.
- **Áudio:** faixa, atraso do áudio, **equalizador embutido**, **compressor** e
  **reverb**.
- **Vídeo:** faixa e **ajustes de imagem** (brilho, contraste, saturação, matiz,
  gama).
- **Reprodução:** velocidade.

Cada efeito tem liga/desliga, os valores podem ser digitados e o botão
**Reset** volta ao padrão do VLC.

<p align="center"><img src="docs/img/fase5-equalizador.png" width="360" alt="Equalizador na barra lateral"></p>

### Linha do tempo de legendas

- Mostra as falas do arquivo de legenda (SRT, WebVTT, ASS/SSA) numa faixa em
  volta do tempo atual. **Arraste** até a legenda ficar sincronizada.
- Ou escolha uma fala e aperte **Line starts now** na hora em que ela for dita.
- Atraso e tamanho podem ser **lembrados por pasta**, e o próximo episódio da
  série já abre ajustado.
- Funciona com arquivos de legenda separados. As faixas embutidas no vídeo
  continuam com os controles normais de atraso.

<p align="center"><img src="docs/img/fase8-linha-tempo-legendas.png" width="360" alt="Linha do tempo de legendas na barra lateral"></p>

### Som

- **AC-3, E-AC-3 e DTS decodificados por padrão:** em vez de mandar
  o som cru para um aparelho que talvez não entenda o formato. Se você tem
  um receiver ou uma TV que decodifica, ligue **HDMI/SPDIF passthrough** em
  Configurações ▸ Audio.
- **Efeitos sem falhas:** ligar e desligar o equalizador, o compressor ou o
  reverb não corta mais o som nem congela o vídeo.
- **Mix mode e modo estéreo** podem ser trocados durante a reprodução sem
  atrasar o vídeo. O som para por cerca de um segundo a cada troca.

### Biblioteca

- **Trilho de ícones** com Vídeos, Música, **Playlists** e **Recentes**.
- **Cartões de vídeo** no estilo do Figma, com selo de duração, agrupados por
  pasta, contagem de itens e campo de busca sempre visível.
- **Caminho de pastas** no topo ("Videos ▶ pasta"), clique para voltar.
- **Fila separada das playlists:** salve a fila como playlist ou limpe a fila
  sem mexer nas playlists salvas.
- As pastas Vídeos e Música entram sozinhas na primeira vez.

<p align="center"><img src="docs/img/fase6-videos.png" width="720" alt="Biblioteca"></p>

### Configurações num cartão

- Abrem como um cartão dentro do player com **Ctrl+P**, de qualquer tela.
- **Busca** (Ctrl+F) no nome e na descrição das opções.
- Categorias com nomes simples em três grupos (App, Media, System): General,
  Interface, Privacy, Controls, Playback, Video, Audio, Subtitles, Library,
  Network, Performance, Recording, Extensions.
- Cada linha é uma opção real do VLC; as opções avançadas ficam a um clique, e
  as preferências clássicas do VLC continuam lá se você precisar.

<p align="center"><img src="docs/img/fase7-configuracoes.png" width="720" alt="Cartão de configurações"></p>

### Extensões

- **Configurações ▸ Extensions** lista as extensões Lua do VLC: abrir, parar,
  buscar, adicionar um arquivo `.lua` e remover (o arquivo vai para a lixeira).
- O VLSub, que procura legendas no OpenSubtitles.org, já vem incluído.
- As extensões ligadas mostram as opções delas no menu View.
- Muitas extensões da internet foram feitas para o VLC 3 e podem não funcionar,
  porque o VEYLO é baseado no VLC 4. São scripts com acesso aos seus arquivos:
  adicione só as que você confia.

<p align="center"><img src="docs/img/extensoes.png" width="720" alt="Categoria Extensions nas configurações"></p>

### Telas de boas-vindas

Na primeira execução, o VEYLO troca o assistente do VLC por três telas: escolher
uma pasta de mídia para a biblioteca, escolher o tema e a cor de destaque e
conhecer os atalhos básicos (lidos da sua configuração de teclas do VLC). Dá
para ver de novo em Configurações ▸ General.

<p align="center"><img src="docs/img/fase8-onboarding.png" width="720" alt="Telas de boas-vindas"></p>

### Personalizar o player

Tools ▸ **Customize Player** deixa a barra de cima e a de controles editáveis:
arraste botões entre elas, traga novos da caixa do meio ou dê uma linha própria
à barra de progresso. Nada é gravado até você apertar Save. Os layouts ficam
salvos como **perfis** (um para filmes, outro para música...) e são trocados em
Tools ▸ Profile.

<p align="center"><img src="docs/img/fase8-personalizacao.png" width="720" alt="Modo de personalização"></p>

### Em seguida

O diálogo "adicionar legendas à pasta" e atualizações automáticas do Flatpak. O roteiro completo está em
[docs/ROADMAP.pt-BR.md](docs/ROADMAP.pt-BR.md).

## Status

| Fase | Descrição | Situação |
|---|---|---|
| 1 | Ambiente de build (VLC 4 no Distrobox/Fedora) | ✅ pronto |
| 2 | Tokens de design (cores, fontes, espaçamentos) | ✅ pronto |
| 3 | Tema e ícones | ✅ pronto |
| 4 | Barra de controles, barra superior e menus | ✅ pronto |
| 5 | Barra lateral e ferramentas de legenda | ✅ pronto |
| 6 | Biblioteca, fila e playlists | ✅ pronto |
| 7 | Configurações | ✅ pronto |
| 8 | Extras (personalização, onboarding etc.) | ✅ pronto |

## Como funciona por dentro

O VEYLO parte da árvore de desenvolvimento do **VLC 4**, cuja interface é escrita
em **Qt/QML**. O trabalho do VEYLO fica concentrado na camada de interface. O
motor de reprodução (libVLC, decodificadores, filtros) é o do VLC, com alguns
patches pequenos na aparência das legendas e na saída de áudio.

```
┌──────────────────────────────┐
│  Interface VEYLO (Qt / QML)  │  ← o que este projeto muda
├──────────────────────────────┤
│  libVLC + módulos do VLC     │  ← motor de reprodução do VideoLAN
├──────────────────────────────┤
│  Sistema (Linux, FFmpeg…)    │
└──────────────────────────────┘
```

## Compilando

O alvo inicial é **Linux**, em especial o **Bazzite** e outros sistemas imutáveis
(Fedora Silverblue, Kinoite etc.). O build acontece dentro de um container
**Distrobox** com Fedora, para não mexer no sistema base. O código do VLC não
fica neste repositório: os scripts baixam o VLC 4 no commit fixado em
`vlc.commit` e aplicam as mudanças do VEYLO que estão em `patches/`.

```bash
git clone https://github.com/Alexandreet/VEYLO.git && cd VEYLO
./scripts/setup-distrobox.sh        # no sistema: cria o container "veylo-dev"
distrobox enter veylo-dev
./scripts/build-medialibrary.sh     # opcional: liga a biblioteca (Vídeos, Música, Playlists)
./scripts/fetch-vlc.sh              # baixa o VLC 4 e aplica os patches
./scripts/build.sh
./scripts/run.sh
```

Para ter o comando `veylo` e um atalho no menu, rode
`./scripts/install-launcher.sh` no sistema depois do primeiro build.

### Flatpak

`./scripts/build-flatpak.sh` gera o `dist/VEYLO.flatpak` a partir da receita em
`flatpak/` (precisa do `flatpak` e do `flatpak-builder`, fora do container).
Instale com os comandos de [Baixar](#baixar).

O Flatpak lê mídia de qualquer pasta, mas só grava em Vídeos, Música, Imagens e
Downloads. As configurações e a biblioteca dele são separadas das do build no
Distrobox.

## Design

O visual do VEYLO se baseia no arquivo comunitário
[VLC Redesign (Community)](https://www.figma.com/design/obHOgsK72aMj3pgvjjmEMM/VLC-Redesign--Community-)
no Figma, criado por **[Juxtopposed](https://www.youtube.com/@juxtopposed)** e publicado sob a licença
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Os créditos completos
estão em [CREDITS.pt-BR.md](CREDITS.pt-BR.md).

## Contribuindo

Contribuições são bem-vindas, seja código, design, tradução, testes ou relatos
de bugs. Leia o [guia de contribuição](CONTRIBUTING.pt-BR.md) e o
[código de conduta](CODE_OF_CONDUCT.pt-BR.md) antes de começar.

## Licença

O VEYLO é software livre, distribuído sob a **GNU General Public License,
versão 2 ou (a seu critério) qualquer versão posterior** (GPL-2.0-or-later),
a mesma licença da interface do VLC. Veja o arquivo [LICENSE](LICENSE).

Em resumo: você pode usar, estudar, modificar e redistribuir o VEYLO, inclusive
comercialmente, desde que versões distribuídas continuem sob a mesma licença e
com o código-fonte disponível.

Detalhes sobre as licenças de cada parte (VLC, libVLC, Qt, design e ícones) estão
em [docs/LICENCAS.md](docs/LICENCAS.md).

## Marcas

"VLC", "VideoLAN" e o logotipo do cone são marcas do VideoLAN. O VEYLO usa nome
e identidade visual próprios e não é endossado pelo VideoLAN.
