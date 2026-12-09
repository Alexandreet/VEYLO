# Ícone do VEYLO

[English](README.md)

![Ícone do VEYLO em vários tamanhos](../../docs/img/icone-veylo.png)

O ícone é um **V feito de barras de áudio**. A onda representa a reprodução de som
e vídeo, e o contorno dela forma o V de VEYLO. Ele usa o laranja de destaque do
design (`#D37918` a `#F5A03A`) sobre fundo escuro (`#232323` a `#0E0E0E`). É uma
criação original do VEYLO e não usa o nome nem o cone do VLC.

## Arquivos

As pastas seguem o padrão
[hicolor do freedesktop](https://specifications.freedesktop.org/icon-theme-spec/latest/),
então podem ser copiadas direto para `/usr/share/icons/hicolor` ou
`~/.local/share/icons/hicolor`.

| Caminho | Uso |
|---|---|
| `hicolor/scalable/apps/veylo.svg` | Ícone principal (7 barras), de 48 px para cima |
| `hicolor/symbolic/apps/veylo-symbolic.svg` | Ícone monocromático para painéis e bandeja |
| `hicolor/<N>x<N>/apps/veylo.png` | PNGs em 16, 22, 24, 32, 48, 64, 128, 256 e 512 px |
| `source/veylo.svg` | Fonte da versão de 7 barras |
| `source/veylo-small.svg` | Versão simplificada de 5 barras, usada nos PNGs de 16 a 32 px |

Em 32 px ou menos os PNGs vêm da versão de 5 barras, porque as 7 barras finas se
misturam nesse tamanho.

## Instalar para testar

```sh
cp -r data/icons/hicolor ~/.local/share/icons/
cp data/veylo.desktop ~/.local/share/applications/
gtk-update-icon-cache ~/.local/share/icons/hicolor 2>/dev/null || true
```

O arquivo `.desktop` executa `veylo`. Por enquanto o build ainda gera `vlc`, então
essa entrada vai funcionar quando o binário for renomeado.

## Licença

GPL-2.0-or-later, como o resto do projeto.
