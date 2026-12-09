# Contributing to VEYLO

<p align="center"><b>English</b> · <a href="CONTRIBUTING.pt-BR.md">Português (Brasil)</a></p>

Thanks for your interest! This guide explains how to report problems, suggest ideas
and submit code or design work. Issues and pull requests are welcome in English or
Portuguese.

## Before you start

- Read the [code of conduct](CODE_OF_CONDUCT.md).
- Check the [open issues](https://github.com/alexandreet/veylo/issues) to avoid
  duplicating work.
- For big changes, open an issue first and explain the idea.

## Reporting bugs

Use the **"Report a bug"** template when opening an issue and include:

- operating system and version (e.g. Bazzite 43, Fedora 45);
- VEYLO version or commit;
- steps to reproduce, what you expected and what happened;
- logs or screenshots, if any.

Security flaws must **not** go into public issues: see [SECURITY.md](SECURITY.md).

## Suggesting improvements

Use the **"Suggest an idea"** template. For visual ideas, a screenshot, sketch or
Figma link helps a lot.

## Submitting code

1. Fork the repository and create a branch from `main`:
   ```sh
   git checkout -b my-improvement
   ```
2. Make small commits with clear messages (see below).
3. Make sure the project builds and that you tested your change.
4. Open a pull request explaining what changed and why. Screenshots or short videos
   are welcome for interface changes.

### Commit messages

Use short, imperative sentences, preferably with a prefix:

```
feat: add cone volume control
fix: seek bar clipping on small screens
docs: update Bazzite build instructions
style: apply color tokens to the sidebar
```

### Code style

- **C/C++:** follow VLC's style (4 spaces, braces on their own line for functions).
- **QML:** 4 spaces; one component per file; colors, fonts and spacing **always**
  come from the theme, never hard-coded values in the component.
- The [`.editorconfig`](.editorconfig) file already sets indentation and line
  endings in most editors.

### License of contributions

By submitting a contribution, you agree that it will be distributed under the
project's license, **GPL-2.0-or-later**. New code files must start with:

```
SPDX-License-Identifier: GPL-2.0-or-later
```

Do not submit code, icons or images you don't have the right to share. If you bring
something from another project, state its origin and license in the pull request.
More details in [docs/LICENSING.md](docs/LICENSING.md).

## Contributing design

The reference design is in Figma (link in the [README](README.md#design)). To
propose visual changes, open an issue with screenshots or a link to your file.
Icons should be submitted as **SVG**.

## Questions

Open an issue with the `question` label. Every question is welcome, including from
beginners.
