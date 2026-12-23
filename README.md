# LaTeX for mathematics

Write course notes and textbooks in LaTeX and build PDFs locally with LuaLaTeX.
This repository contains the shared styles in `styles/`, starter files in `templates/`, and tools in `scripts/`.
Keep manuscripts, figures, and bibliographies in a separate local Git repository at `books/`.

## Build your first book

Install Bash, Git, TeX Live with LuaLaTeX, latexmk, Biber, and TeX Gyre Termes, and a version of
tex-fmt that supports math and table alignment. Run the following commands from the repository root
to start a new collection. If you already have a manuscript repository, restore it at `books/` and
run `./scripts/build` with an existing book's directory name.

```bash
git init -b main books
./scripts/new-book course-notes
./scripts/build course-notes
```

Open `build/course-notes/book.pdf`. The cover shows only the course title, followed by the table of
contents on the next page. Edit `\subjecttitle` in `books/course-notes/book.tex` to change both the
cover and the PDF title.

## Organize a book

- List chapters in reading order in `book.tex` using `\include{chapters/topic/chapter}`.
- Put `\chapter{...}` and the ordered section inputs, such as `\input{chapters/topic/section}`,
  in `chapters/topic/chapter.tex`. Put each `\section{...}` and its text in the corresponding section file.
- Copy `templates/chapter.tex` and `templates/section.tex` when starting a new chapter.
- Define book-specific macros in `book-macros.sty`. `new-book` creates it next to `book.tex`.
- Add sources to `references.bib` and use `\printbibliography` where the references should appear.
- To build one chapter, add `\includeonly{chapters/topic/chapter}` before `\begin{document}`.

## Everyday commands

| Task | Command |
|---|---|
| Build one book | `./scripts/build course-notes` |
| Build all books | `./scripts/build --all` |
| Rebuild on changes | `./scripts/watch course-notes` |
| Format a file or directory inside the project | `./scripts/format books/course-notes` |
| Format an editor buffer | `./scripts/format --stdin` |
| Remove one book's build output | `./scripts/clean course-notes` |

Open this repository in VS Code and install the recommended extensions. LaTeX Workshop formats and
builds on save, opens PDFs in a tab, and supports SyncTeX. Other editors can call the same scripts.
`tex-fmt.toml` sets two-space indentation, a 120-character wrap target, and `&` alignment in math and tables.

## Local history and license

Use `git -C books status` to review manuscript changes. Back up `books/` separately.
The [MIT License](LICENSE) covers the shared tools, styles, and templates.
