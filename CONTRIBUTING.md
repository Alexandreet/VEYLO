# Como contribuir com o VEYLO

Obrigado pelo interesse! Este guia explica como relatar problemas, sugerir ideias e
enviar código ou design.

## Antes de começar

- Leia o [código de conduta](CODE_OF_CONDUCT.md).
- Veja as [issues abertas](https://github.com/alexandreet/veylo/issues) para não
  duplicar trabalho.
- Para mudanças grandes, abra uma issue primeiro e explique a ideia.

## Relatando bugs

Use o modelo **"Relatar um bug"** ao abrir uma issue e inclua:

- sistema operacional e versão (ex.: Bazzite 43, Fedora 45);
- versão ou commit do VEYLO;
- passos para reproduzir, o que esperava e o que aconteceu;
- logs ou capturas de tela, se houver.

Falhas de segurança **não** devem ir para issues públicas: veja
[SECURITY.md](SECURITY.md).

## Sugerindo melhorias

Use o modelo **"Sugerir uma ideia"**. Se for algo visual, um print, rascunho ou link
para o Figma ajuda muito.

## Enviando código

1. Faça um fork do repositório e crie uma branch a partir de `main`:
   ```sh
   git checkout -b minha-melhoria
   ```
2. Faça commits pequenos e com mensagens claras (veja abaixo).
3. Garanta que o projeto compila e que você testou a mudança.
4. Abra um pull request explicando o que mudou e por quê. Prints ou vídeos curtos
   são bem-vindos em mudanças de interface.

### Mensagens de commit

Use frases curtas no imperativo, de preferência com um prefixo:

```
feat: adiciona controle de volume em cone
fix: corrige corte da barra de progresso em telas pequenas
docs: atualiza instruções de build no Bazzite
style: aplica tokens de cor na barra lateral
```

Português ou inglês, como preferir, desde que claro.

### Estilo de código

- **C/C++:** siga o estilo do VLC (4 espaços, chaves em linha própria para funções).
- **QML:** 4 espaços; um componente por arquivo; cores, fontes e espaçamentos
  **sempre** vindos do tema, nunca valores soltos no componente.
- O arquivo [`.editorconfig`](.editorconfig) já configura indentação e finais de linha
  na maioria dos editores.

### Licença das contribuições

Ao enviar uma contribuição, você concorda que ela seja distribuída sob a licença do
projeto, **GPL-2.0-or-later**. Arquivos novos de código devem começar com:

```
SPDX-License-Identifier: GPL-2.0-or-later
```

Não envie código, ícones ou imagens que você não tenha direito de compartilhar.
Se trouxer algo de outro projeto, indique a origem e a licença no pull request.
Mais detalhes em [docs/LICENCAS.md](docs/LICENCAS.md).

## Contribuindo com design

O design de referência está no Figma (link no [README](README.md#design)). Para
propor mudanças visuais, abra uma issue com prints ou um link para o seu arquivo.
Ícones devem ser enviados em **SVG**.

## Dúvidas

Abra uma issue com a etiqueta `pergunta`. Toda pergunta é bem-vinda, inclusive
de quem está começando.
