# Fase 2: tokens de design

![Tema escuro, tema claro, destaque roxo e destaque rosa](img/fase2-temas.png)

*Da esquerda para a direita, de cima para baixo: escuro (padrão), claro, destaque roxo e destaque rosa.*

## O que mudou

Todas as cores do VEYLO agora ficam num lugar só: o arquivo
`modules/gui/qt/style/veylotokens.hpp`, criado pelo `patches/0002`. Os temas
claro e escuro usam as mesmas regras e só trocam os valores, então mudar uma
cor ali muda o app inteiro.

Cada valor tem uma etiqueta dizendo de onde veio:

| Etiqueta | Significa |
|---|---|
| `[figma]` | lido direto das variáveis do Figma |
| `[png]` | amostrado de uma imagem exportada (provisório) |
| `[inferido]` | escolhido por nós porque o Figma ainda não foi lido nesse ponto |

## Cor de destaque

São as 9 cores do Figma: **Laranja** (padrão), **Vermelho** (`red`), **Amarelo**
(`yellow`), **Verde** (`green`), **Ciano** (`cyan`), **Azul** (`blue`), **Roxo**
(`purple`), **Rosa** (`pink`) e **Cinza** (`gray`). Também valem **Sistema** (a cor
do KDE/GNOME) e qualquer cor no formato `#RRGGBB`.

Para testar sem mexer em nada:

```bash
./scripts/run.sh --qt-accent-color=purple
```

Para deixar fixo: **Ferramentas > Preferências > Mostrar configurações: Todas >
Interface > Interfaces principais > Qt > Accent color**. A tela bonita de
configurações, com as bolinhas de cor do Figma, é a Fase 7.

## Abrir pelo menu do sistema

O `patches/0003` faz a janela se identificar como `veylo`, que é o nome que o
atalho e o ícone novo esperam. Para criar o comando `veylo` e o atalho no
menu de aplicativos, rode **fora** do container, depois do primeiro build:

```bash
./scripts/install-launcher.sh
```

Depois disso, "VEYLO" aparece no menu com o ícone novo e abre o player de
dentro do container. Para desfazer: `./scripts/install-launcher.sh --remove`.
O ícone e o atalho vêm da pasta `data/`; se ela ainda não existir no seu
repositório, o script cria só o comando `veylo` e avisa.

Os valores do Figma usados aqui estão em `design/` (`accent-colors.json`,
`theme-colors.json` e `measures.json`).

![Laranja, verde e o player com as fontes do Figma](img/fase2-figma.png)

## O que ainda falta nesta fase

Estes pontos dependem de ler o Figma de novo:

- **Cantos e espaçamentos** entram junto com os componentes da Fase 3
  (botões, toggles, sliders), já com as medidas de `design/measures.json`.
- **Alguns tons do tema claro**, que o Figma não define, continuam marcados
  como `[inferido]`.

## Como isto foi testado

Os três patches aplicaram do zero com `fetch-vlc.sh`, o VLC compilou com
Qt 6.10, e as imagens acima vêm do programa rodando (escuro, claro, roxo e
rosa). O `install-launcher.sh` foi testado instalando e removendo o atalho e
os ícones; abrir pelo `distrobox enter` precisa do Bazzite de verdade.
