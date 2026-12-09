# Roteiro do VEYLO

<p align="center"><a href="ROADMAP.md">English</a> · <b>Português (Brasil)</b></p>

Ordem de construção planejada. Cada fase entrega algo utilizável antes da seguinte.

## Fase 1: ambiente de build
- [ ] Container Distrobox com Fedora no Bazzite
- [ ] Dependências de build do VLC 4 instaladas
- [ ] VLC 4 compilando e abrindo a partir do container
- [ ] Primeira mudança visível no QML ("olá mundo")

## Fase 2: tokens de design
- [ ] Arquivo de tema único em QML com cores, fontes, raios e espaçamentos
- [ ] Temas escuro e claro
- [ ] Rampa de cores de destaque (laranja, roxo, rosa e demais)

## Fase 3: tema e ícones
- [x] Ícone do app (V de barras de áudio, `data/icons`)
- [ ] Fonte Inter
- [ ] Conjunto de ícones em SVG (monocromático e duas cores)
- [ ] Componentes base: botões, toggles, sliders, dropdowns

## Fase 4: interface do player
- [ ] Barra superior com título e controles da janela
- [ ] Barra de controles com barra de progresso grossa
- [ ] Controle de volume em cone
- [ ] Barras que aparecem ao passar o mouse
- [ ] Menu de clique direito com atalhos

## Fase 5: barra lateral
- [ ] Abas de Legendas, Áudio, Vídeo e Reprodução
- [ ] Painéis de efeitos (equalizador, compressor, reverb, ajustes de vídeo)
- [ ] Sincronização e aparência de legendas

## Fase 6: biblioteca
- [ ] Trilho de ícones (Início, Vídeos, Música, Rede, Playlists, Recentes)
- [ ] Painel compacto dentro do player
- [ ] Biblioteca completa em grade, com ordenação e busca
- [ ] Fila separada das playlists

## Fase 7: configurações
- [ ] Janela de configurações com busca e categorias
- [ ] Seletor de tema e de cor de destaque

## Fase 8: extras
- [ ] Modo de personalização (arrastar e soltar) com perfis
- [ ] Onboarding
- [ ] Linha do tempo de legendas e predefinições por série
- [ ] Miniaturas na barra de progresso
- [ ] Empacotamento (Flatpak / AppImage)
