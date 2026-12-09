# Licenças do VEYLO

<p align="center"><a href="LICENSING.md">English</a> · <b>Português (Brasil)</b></p>

Este documento explica por que o VEYLO usa a GPL-2.0-or-later e quais licenças se
aplicam a cada parte do projeto. Não é aconselhamento jurídico.

## Licença do projeto

**GPL-2.0-or-later** (GNU General Public License, versão 2 ou qualquer versão
posterior). O texto completo está em [`LICENSE`](../LICENSE).

Cabeçalho recomendado para arquivos de código novos:

```c
// SPDX-License-Identifier: GPL-2.0-or-later
// Copyright (C) 2026 Contribuidores do VEYLO
```

Para QML e outros formatos, use o mesmo texto com o comentário adequado
(`//` em QML/JS, `#` em shell/Meson/CMake).

## Por que GPL-2.0-or-later

O VEYLO é construído modificando a interface Qt/QML do VLC 4. As partes do VLC
têm licenças diferentes:

| Parte do VLC | Licença | Efeito sobre o VEYLO |
|---|---|---|
| libVLC e libvlccore (o motor) | LGPL-2.1-or-later | Pode ser usado por programas de qualquer licença. |
| A maioria dos módulos (decodificadores, saídas etc.) | LGPL-2.1-or-later | Idem. |
| Interface Qt (`modules/gui/qt`) e o app VLC | GPL-2.0-or-later | Quem modifica e distribui precisa usar uma licença compatível com a GPL. |

Como o VEYLO é uma modificação da interface Qt, ele é uma obra derivada de código
GPL-2.0-or-later. Por isso precisa ser distribuído sob GPL-2.0-or-later ou
GPL-3.0-or-later. Escolhemos a GPL-2.0-or-later porque:

- é exatamente a licença da interface do VLC, o que facilita trocar código nos dois
  sentidos (inclusive enviar correções de volta ao VLC);
- o "or later" permite combinar o VEYLO com bibliotecas sob GPL-3 / LGPL-3, como o
  Qt 6.

### E se quisermos uma licença permissiva (MIT, Apache)?

Só seria possível se o VEYLO deixasse de reaproveitar a interface do VLC e virasse
um aplicativo escrito do zero, que apenas usa a libVLC (LGPL) como biblioteca.
Isso exigiria reescrever toda a interface e mudaria o plano do projeto.

## O que a GPL exige na prática

Ao distribuir o VEYLO (binários, AppImage, Flatpak etc.):

1. Disponibilize o código-fonte correspondente, incluindo as modificações.
2. Mantenha os avisos de copyright e de licença.
3. Distribua as versões modificadas também sob a GPL.

Usar o VEYLO no próprio computador, sem distribuir, não gera obrigação nenhuma.

## Dependências de terceiros

| Componente | Licença | Observações |
|---|---|---|
| VLC 4 (interface Qt) | GPL-2.0-or-later | Base da interface. |
| libVLC / libvlccore | LGPL-2.1-or-later | Motor de reprodução. |
| Qt 6 | LGPL-3.0 / GPL (e comercial) | Usado sob LGPL-3.0, compatível graças ao "or later". |
| FFmpeg e demais libs do VLC | Variadas (LGPL/GPL) | Seguem as licenças do VLC. |
| Fonte Inter | SIL Open Font License 1.1 | Pode ser empacotada junto; manter o arquivo OFL. |

## Design e ícones

O visual se baseia no arquivo comunitário
[VLC Redesign (Community)](https://www.figma.com/design/obHOgsK72aMj3pgvjjmEMM/VLC-Redesign--Community-)
do Figma, criado por Juxtopposed. Arquivos gratuitos do Figma Community são publicados sob
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), que permite uso,
adaptação e uso comercial **com atribuição** ao autor original. A atribuição está
em [`CREDITS.pt-BR.md`](../CREDITS.pt-BR.md).

Ícones e imagens exportados desse arquivo continuam sob CC BY 4.0. Ícones e artes
criados pelo próprio projeto VEYLO seguem a licença do projeto, a menos que o
arquivo indique outra.

## Marcas registradas

"VLC", "VideoLAN" e o logotipo do cone são marcas do VideoLAN. As licenças de
software não dão direito de uso dessas marcas. O VEYLO:

- usa nome e logotipo próprios;
- não usa o cone do VLC como ícone do aplicativo;
- pode dizer que é "baseado no VLC" ou "usa a libVLC", de forma descritiva.

## Referências

- [Relicenciamento da libVLC para LGPL (VideoLAN)](https://videolan.org/press/lgpl-libvlc.html)
- [Módulos do VLC em LGPL (VideoLAN)](https://images.videolan.org/press/lgpl-modules.html)
- [Direitos autorais e licenças no Figma Community](https://help.figma.com/hc/en-us/articles/360042296374-Figma-Community-copyright-and-licensing)
- [GPL-2.0 (GNU)](https://www.gnu.org/licenses/old-licenses/gpl-2.0.html)
