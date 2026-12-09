# Fase 1: compilar o VEYLO no Bazzite

Este guia leva você do zero até abrir o VEYLO compilado no seu computador.
São quatro comandos. A primeira compilação demora (de 15 a 40 minutos,
dependendo do processador); as seguintes levam um ou dois minutos.

| Antes (VLC 4 puro) | Depois (VEYLO, Fase 1) |
|---|---|
| ![VLC 4 sem mudanças](img/fase1-antes.png) | ![VEYLO com as cores do Figma](img/fase1-depois.png) |

## Como o projeto está organizado

O VEYLO não guarda uma cópia inteira do VLC no GitHub (seriam centenas de
megabytes). Em vez disso:

- `vlc.commit` diz **qual versão exata** do VLC 4 usamos como base.
- `patches/` guarda **só as nossas mudanças**, como arquivos `.patch`.
- `scripts/fetch-vlc.sh` baixa o VLC naquela versão para a pasta `vlc/` e
  aplica os patches por cima.
- As pastas `vlc/` e `build/` ficam só no seu computador (estão no `.gitignore`).

Assim fica fácil ver o que o VEYLO mudou e atualizar o VLC no futuro.

> **Usando Fedora normal (não o Bazzite)?** Dá para pular o container:
> rode `./scripts/install-deps-fedora.sh` direto e siga do passo 4.

## Por que um container?

O Bazzite é um sistema "imutável": a base do sistema é travada e não aceita
instalar ferramentas de compilação direto. O Distrobox, que já vem no Bazzite,
cria um Fedora normal dentro de um container. Lá dentro instalamos tudo sem
mexer no sistema, e as janelas abertas no container aparecem na sua área de
trabalho como qualquer outro programa. Sua pasta pessoal é a mesma dentro e
fora do container.

## Passo a passo

Abra o terminal (Konsole) no Bazzite.

### 1. Baixar este repositório

```bash
cd ~
git clone https://github.com/alexandreet/veylo.git
cd veylo
```

### 2. Criar o container e instalar as dependências (uma vez só)

```bash
./scripts/setup-distrobox.sh
```

Isso cria um container chamado `veylo-dev` com Fedora 45 e instala o
compilador, o Qt 6 e as bibliotecas do VLC. Ele vai pedir para você criar
uma senha para o container na primeira vez. No final aparece algo como
`OK Qt 6.x instalado`.

### 3. Entrar no container

```bash
distrobox enter veylo-dev
cd ~/veylo
```

Repare que o começo da linha do terminal muda: agora você está "dentro" do
Fedora. Os próximos comandos são todos aqui dentro.

### 4. Baixar o VLC, compilar e abrir

```bash
./scripts/fetch-vlc.sh
./scripts/build.sh
./scripts/run.sh
```

Na primeira vez aparece uma janela do VLC sobre privacidade e acesso à
rede. Clique em **Next** (ela vai ser substituída pelo onboarding do VEYLO
na Fase 8). Depois disso, abre a janela escura com o laranja do VEYLO, igual à
imagem "Depois" acima. Para abrir um vídeo direto:
`./scripts/run.sh ~/Vídeos/arquivo.mkv`.

## O dia a dia

Sempre dentro do container (`distrobox enter veylo-dev`):

| Quero... | Comando |
|---|---|
| Recompilar depois de mudar algo | `./scripts/build.sh` |
| Abrir o VEYLO | `./scripts/run.sh` |
| Recompilar do zero (quando algo ficar estranho) | `./scripts/build.sh --clean` |
| Pegar os patches novos depois de um `git pull` | `./scripts/fetch-vlc.sh --reset` e depois `./scripts/build.sh` |
| Ter a biblioteca de mídia (Vídeos, Música, Playlists), só uma vez | `./scripts/install-deps-fedora.sh`, `./scripts/build-medialibrary.sh` e depois `./scripts/build.sh` |

### Como uma mudança no visual vira um patch

O código da interface fica em `vlc/modules/gui/qt/`. Para salvar uma mudança:

```bash
# 1. edite os arquivos dentro de vlc/ e teste com build.sh + run.sh
# 2. registre a mudança no git do VLC
git -C vlc commit -am "qt: descreva a mudança"
# 3. transforme os commits em arquivos de patch
./scripts/save-patches.sh
# 4. salve no repositório do VEYLO
git add patches && git commit -m "Descreva a mudança"
```

Quando o Claude Code estiver trabalhando no repositório, ele segue esse mesmo
fluxo.

## O que a Fase 1 muda no VLC

O patch `0001` é o nosso "olá mundo": uma mudança pequena, mas visível, para
provar que o ciclo inteiro funciona.

- **Cor de destaque:** laranja do Figma, `#D37918` no tema escuro e
  `#E8851A` no claro (antes era `#FF8800`).
- **Fundos escuros do Figma:** `#090909`, `#0E0E0E`, `#191919`, `#1B1B1B`,
  e divisores `#222222` e `#373737`.
- **Tema escuro por padrão** na primeira vez que o programa abre.
- **Nome da janela:** "VEYLO".

A biblioteca de mídia (Vídeos, Músicas) depende da `libmedialibrary` 0.14,
que o Fedora não tem: `./scripts/build-medialibrary.sh` baixa e compila
ela em `deps/` (Fase 6). O cone do VLC foi
trocado pela marca do VEYLO no `patches/0006`.

## Se der erro

> **O player fechava sozinho ao abrir um arquivo?** Isso foi corrigido no
> `patches/0005`. Atualize com `git pull`, depois rode
> `./scripts/fetch-vlc.sh --reset` e `./scripts/build.sh` dentro do container.

1. Copie as últimas 20 linhas do terminal.
2. Mande para o Claude no projeto, dizendo qual comando você rodou.

Erros comuns:

- **Faixa transparente ao lado do vídeo**: no Wayland, o VLC 4 não pinta a
  sobra ao lado do vídeo. O `run.sh` usa o XWayland por padrão para evitar
  isso. Para testar o Wayland puro: `VEYLO_WAYLAND=1 ./scripts/run.sh`.

- **`Codec not supported ... "hevc"` (o áudio toca, o vídeo não)**: o
  container estava com o ffmpeg "free" do Fedora, que não decodifica H.265.
  Rode `./scripts/install-deps-fedora.sh` de novo dentro do container: ele
  ativa o RPM Fusion e troca pelo ffmpeg completo.

- **`configure: error: ... not found`**: falta uma biblioteca no container.
  O nome dela aparece na mensagem; mande para o Claude, que ajusta o
  `install-deps-fedora.sh`.
- **`VLC is not supposed to be run as root`**: você usou `sudo` no
  `run.sh`. Rode sem `sudo`.
- **Janela não abre / erro de "display"**: saia do container (`exit`) e
  entre de novo com `distrobox enter veylo-dev`.

## Como isto foi testado

Os scripts `fetch-vlc.sh`, `build.sh` e `run.sh` foram testados do zero num
container Linux com Qt 6.10: o VLC compilou, o patch aplicou e a janela abriu
(as imagens acima são desse teste). O `install-deps-fedora.sh` ainda **não**
foi rodado num Fedora de verdade, porque o ambiente de teste não tinha acesso
aos servidores do Fedora. Os nomes dos pacotes seguem o padrão do Fedora, e o
script pula os que não existirem; se o `configure` reclamar de alguma
biblioteca, é só ajustar a lista.
