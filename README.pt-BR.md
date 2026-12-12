<div align="center">

# VEYLO

**Um player de mídia moderno, construído sobre o motor do VLC.**

[![Licença: GPL v2+](https://img.shields.io/badge/licen%C3%A7a-GPL--2.0--or--later-blue.svg)](LICENSE)
![Status: pré-alfa](https://img.shields.io/badge/status-pr%C3%A9--alfa-orange.svg)
![Plataforma: Linux](https://img.shields.io/badge/plataforma-Linux-lightgrey.svg)

</div>

<p align="center"><a href="README.md">English</a> · <b>Português (Brasil)</b></p>

---

> ⚠️ **Projeto em fase inicial.** Ainda não há versão para download. O código, a
> documentação e o visual mudam a todo momento.

## O que é

O VEYLO é um player de vídeo e música de código aberto que repensa a interface do
VLC sem abrir mão do que o VLC faz de melhor: tocar praticamente qualquer coisa.

A reprodução continua nas mãos do motor do VLC (libVLC). O que muda é tudo o que
você vê e toca: uma interface escura e limpa, com cor de destaque configurável,
controles mais fáceis de achar e a biblioteca dentro do próprio player, para você
nunca precisar sair do vídeo.

O VEYLO **não é um produto oficial do VideoLAN** nem tem ligação com o projeto VLC.

## Principais ideias

- **Visual novo:** tema escuro (e claro) com cor de destaque à escolha, cantos
  arredondados, fonte Inter e um conjunto próprio de ícones.
- **Barra de controles repensada:** barra de progresso mais grossa, controle de
  volume em cone e atalhos claros para áudio, legendas e fila.
- **Barra lateral com abas:** legendas, áudio, vídeo e reprodução num só lugar,
  sem menus escondidos.
- **Biblioteca integrada:** vídeos, músicas, playlists e itens recentes num painel
  lateral, com fila separada das playlists.
- **Configurações organizadas:** categorias com nomes simples e busca.
- **Miniaturas na barra de progresso:** uma imagem do vídeo acima do tempo ao
  passar o mouse.
- **Onboarding:** telas de boas-vindas na primeira execução para escolher a
  pasta de mídia, o tema, a cor de destaque e conhecer os atalhos básicos.
- **Mais adiante:** linha do tempo de legendas, predefinições por série e modo
  de personalização da interface.

O roteiro completo está em [docs/ROADMAP.pt-BR.md](docs/ROADMAP.pt-BR.md).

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
| 8 | Extras (personalização, onboarding etc.) | 🚧 em andamento |

## Como funciona por dentro

O VEYLO parte da árvore de desenvolvimento do **VLC 4**, cuja interface é escrita
em **Qt/QML**. O motor de reprodução (libVLC, decodificadores, filtros) é usado
como está; o trabalho do VEYLO fica concentrado na camada de interface.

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

> As instruções detalhadas ainda estão sendo escritas e testadas. Esta seção
> será atualizada assim que o primeiro build estiver validado.

O alvo inicial é **Linux**, em especial o **Bazzite** e outros sistemas imutáveis
(Fedora Silverblue, Kinoite etc.). Nesses sistemas o build acontece dentro de um
container **Distrobox** com Fedora, para não mexer no sistema base.

Resumo do caminho:

1. Criar um container Fedora com o Distrobox.
2. Instalar as dependências de build do VLC 4 dentro dele.
3. Clonar este repositório e o código-fonte do VLC.
4. Compilar e rodar o VEYLO a partir do container.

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
