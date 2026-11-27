# Template LaTeX

Template para desenvolvimento local de documentos LaTeX no Arch Linux e em sistemas baseados em Debian.

## Dependências

Arch Linux:

```bash
sudo pacman -S --needed texlive make
```

O grupo `texlive` já inclui `pdflatex`, `bibtex` e `latexmk`.

Debian, Ubuntu e derivados (apt):

```bash
sudo apt update
sudo apt install texlive-latex-recommended texlive-latex-extra texlive-fonts-recommended texlive-bibtex-extra latexmk make
```

## Uso

```bash
make
```

```bash
make watch
```

```bash
make clean
```

Os PDFs são gerados em `build/main-backend.pdf` e `build/main-datascience.pdf`.

## Estrutura

```
main-backend.tex       currículo backend/fullstack
main-datascience.tex  currículo data science
preamble.tex       pacotes e configurações
sections/          seções compartilhadas e variantes por versão
sections/experiencia/ e sections/projetos/   uma entrada por arquivo
figures/           imagens (já configurado em \graphicspath)
tables/            tabelas
bib/               arquivos .bib
.latexmkrc         configuração do latexmk
.github/workflows/ compilação no GitHub Actions
```

## Português

Hifenização em português exige um pacote de idioma extra.

Arch Linux:

```bash
sudo pacman -S texlive-langportuguese
```

Debian, Ubuntu e derivados:

```bash
sudo apt install texlive-lang-portuguese
```

Depois adicione `\usepackage[brazilian]{babel}` em `preamble.tex`.

## CI

O workflow roda apenas ao subir uma tag cujo commit esteja na `main`. Ele
compila `main-backend.tex` e `main-datascience.tex` com a action `xu-cheng/latex-action` e cria uma release com
o título "Artefato" e os dois PDFs anexados:

```bash
git tag v1.0.0
git push origin v1.0.0
```
