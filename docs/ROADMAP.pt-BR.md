# Roteiro do VEYLO

<p align="center"><a href="ROADMAP.md">English</a> · <b>Português (Brasil)</b></p>

Ordem de construção planejada. Cada fase entrega algo utilizável antes da seguinte.

## Fase 1: ambiente de build
- [x] Container Distrobox com Fedora no Bazzite (`scripts/setup-distrobox.sh`)
- [x] Dependências de build do VLC 4 instaladas (`scripts/install-deps-fedora.sh`, usado na distrobox Fedora)
- [x] VLC 4 compilando e abrindo (`scripts/build.sh` e `scripts/run.sh`)
- [x] Primeira mudança visível ("olá mundo", `patches/0001`)

## Fase 2: tokens de design
- [x] Arquivo único de cores (`style/veylotokens.hpp`, `patches/0002`)
- [x] Tamanhos de fonte do Figma (10/12/14/16, `patches/0008`); raios e espaçamentos entram com os componentes da Fase 3
- [x] Temas escuro e claro
- [x] As 9 cores de destaque do Figma (`patches/0008`)

## Fase 3: tema e ícones
- [x] Ícone do app (V de barras de áudio, `data/icons`)
- [x] Fonte Inter (`patches/0004`; no Fedora vem do pacote `rsms-inter-fonts`)
- [x] Ícones do Figma na fonte de ícones (`patches/0011`, 65 de 97 glifos; mapa em `design/icon-map.json`, conversor em `tools/figma2glyph.py`)
- [x] Componentes base: barra de progresso, sliders, toggles e dropdowns (`patches/0009`, `0010`); botões entram com a barra de controles da Fase 4

## Fase 4: interface do player
- [x] Barra superior de 40 px com título centralizado (`patches/0013`); botões da janela ficam com a barra do sistema
- [x] Barra de controles do Figma numa linha só, botão play 54x28 (`patches/0012`)
- [x] Volume 88x28 do Figma (`patches/0012`)
- [x] Barras que somem com o mouse parado (comportamento do VLC, conferido no Bazzite)
- [x] Menu de clique direito com atalhos e cores do tema (`patches/0014`)

## Fase 5: barra lateral
- [x] Abas de Legendas, Áudio, Vídeo e Reprodução (`patches/0015`)
- [x] Equalizador de 10 bandas com presets no painel de Áudio (`patches/0016`)
- [x] Compressor, reverb e ajustes de imagem no painel (`patches/0019`)
- [x] Sincronização de legendas e áudio na barra lateral (`patches/0015`) e aparência das legendas: tamanho, cor, contorno e fundo (`patches/0019`), também nas legendas em imagem (PGS) e ASS (`patches/0034`)

## Fase 6: biblioteca
- [x] Trilho de ícones (`patches/0020`): Início, Vídeos, Música, Rede e Descobrir
- [x] Playlists (vídeo e música juntas) e Recentes como itens próprios do trilho (`patches/0023`)
- [x] Script para compilar a `libmedialibrary` 0.14 (`scripts/build-medialibrary.sh`); pastas Vídeos e Música adicionadas na primeira execução
- [x] Biblioteca compacta dentro do player: botão "Library" na barra superior (`patches/0024`)
- [x] Biblioteca em grade com os cartões de vídeo do Figma, contagem de itens, ordenação e campo de busca sempre visível (`patches/0023`)
- [x] Caminho de pastas no cabeçalho (Vídeos ▶ The Wand), vídeos agrupados por pasta por padrão (`patches/0026`)
- [x] Fila separada das playlists: painel "Queue" com "Salvar fila como playlist" e "Limpar fila" (`patches/0027`)

## Fase 7: configurações
- [x] Janela de configurações com busca e categorias, seguindo o Figma (`patches/0028`): 12 categorias ligadas às opções reais do VLC, "Advanced Options" em cada categoria e atalho para todas as preferências do VLC
- [x] Seletor de tema e de cor de destaque, aplicado na hora (`patches/0028`)
- [x] Categoria Extensions (`patches/0041`): VLC compilado com Lua; listar, ligar, parar, adicionar e remover extensões

## Fase 8: extras
- [x] Modo de personalização com perfis (`patches/0036`): arrastar e soltar botões na barra de cima e na de controles, barra de progresso em linha própria, layouts salvos como perfis e trocados em Tools ▸ Profile
- [ ] Itens de personalização desenhados no Figma que ainda não têm função pronta no VLC: HDR, zoom, pulos de 15 s, miniatura, nome da playlist, replay, favorito
- [x] Onboarding (`patches/0032`): boas-vindas e pasta de mídia, tema e cor de destaque, atalhos básicos; substitui o assistente de primeira execução do VLC e pode ser reaberto em Configurações ▸ General
- [x] Linha do tempo de legendas e predefinições por série (`patches/0033`): as falas do arquivo de legenda numa faixa em volta do tempo atual, arrastar para mudar o atraso, "Line starts now" para acertar uma fala; atraso e tamanho guardados por pasta (temporada/série)
- [ ] Diálogo "Adicionar legendas à pasta" do Figma (uma legenda para cada episódio)
- [x] Miniaturas na barra de progresso: imagem do vídeo acima do tempo ao passar o mouse (`patches/0031`, arquivos locais; dá para desligar em Interface ▸ Playback Controls)

## Fase 9: distribuição em Flatpak
- [x] Manifesto Flatpak (runtime KDE com Qt 6) compilando o VLC 4 com os patches do VEYLO
- [x] Ícone, atalho (`veylo.desktop`) e metainfo AppStream
- [x] Permissões mínimas (arquivos de mídia, áudio, aceleração de vídeo)
- [x] Build automático no GitHub Actions gerando o `.flatpak`
- [ ] Repositório próprio para instalar e atualizar pelo Discover/GNOME Software
- [ ] Publicação no Flathub, com nome e marca próprios do VEYLO
- [ ] Mais adiante: versão AppImage
