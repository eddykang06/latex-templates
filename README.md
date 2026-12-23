# latex-templates

Shared preamble in `common/eddy.sty`.

`new.py`: copies a template into a new folder and zips it for Overleaf.

```sh
python new.py <template> <name> [dir]
```

- `<template>`: `notes`, `research`, `problem-set`, `beamer`, `resume` or `cv`
- `<name>`: your new project's folder name
- `[dir]`: where to create it (optional; default: current folder)

Example: `python new.py notes stat210-notes ~/classes`

Upload `<name>.zip` to Overleaf (New Project > Upload Project).
