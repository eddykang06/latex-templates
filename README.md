# latex-templates

My LaTeX starting points: one shared preamble and a template for each kind of
document I write. New documents are made from here. Finished documents live in
Overleaf (or their own project repos) and are never synced back.

## Templates

| Template | For |
|---|---|
| [notes](templates/notes/main.tex) | course and reading notes |
| [research](templates/research/main.tex) | research writeups |
| [problem-set](templates/problem-set/main.tex) | homework |
| [beamer](templates/beamer/main.tex) | slides |

Everything shared lives in `common/`:

- `eddy.sty`: shared preamble (packages, environments, macros).
- `refs.bib`: master bibliography. Every new project gets a copy.

## Make a new document

In PowerShell:

```powershell
.\new.ps1 notes cs2281-notes -Dir C:\Users\eddyk\projects\classes
```

On macOS, Linux, or a cluster:

```sh
./new notes cs2281-notes ~/projects/classes
```

This creates `cs2281-notes/` with `main.tex`, `eddy.sty` and `refs.bib`
side by side, plus `cs2281-notes.zip`. In Overleaf, choose
**New Project > Upload Project** and pick the zip.

Overleaf can't see files outside a project, so each project keeps its own copy
of `eddy.sty`. Changes to the repo reach new projects, not old ones. To update an
old project, copy the new `eddy.sty` into it by hand.

## Add a template

Make `templates/<name>/main.tex` that starts with `\usepackage{eddy}`, plus any
files it needs beside it. `new` and `new.ps1` pick it up automatically.
