# Iris Forma Build Documentation

## Dependencies

- Python 3.12
- [`uv`](https://docs.astral.sh/uv/) (used by the Makefile to run pinned tools)
- `make` (Git Bash / WSL on Windows)
- Network access to PyPI on first install

Build dependencies are pinned in `requirements.txt` (generated from
`requirements.in`).

## Quickstart

```sh
make setup      # creates .venv and installs requirements.txt
make            # builds the variable fonts (same as `make build`)
```

Build outputs:

- `fonts/.intermediate/IrisForma[GRAD,opsz,wght].ttf` (intermediate VF)
- `fonts/.intermediate/IrisForma-Italic[GRAD,opsz,wght].ttf`
- `fonts/variable/IrisForma[GRAD,opsz,wght].ttf` (patched VF)
- `fonts/variable/IrisForma-Italic[GRAD,opsz,wght].ttf`

## Other targets

- `make all` — build variable fonts, static instances (`make static`), Android
  subsets (`make android`) and Figma-flavoured VFs (`make figma`)
- `make test` — run Fontspector with the Iris Forma QA profile/plugins
- `make clean` — remove generated intermediates, `fonts/` and `.venv`

## Building without make

On Windows without `make`, run the same steps through `uv` directly:

```powershell
uv venv --python 3.12 .venv
uv pip install --python .venv\Scripts\python.exe -r requirements.txt
uv run --with-requirements requirements.txt gftools builder sources/config.yaml
uv run --script scripts/patch-figma-fvar.py `
  "fonts/.intermediate/IrisForma[GRAD,opsz,wght].ttf" `
  --output "fonts/variable/IrisForma[GRAD,opsz,wght].ttf"
```

## Source inputs

- Designspaces: `sources/IrisForma.designspace`, `sources/IrisForma-Italic.designspace`
- UFO masters: `sources/IrisForma-*.ufo`, `sources/IrisForma-Italic-*.ufo`
- Feature files: `sources/family.fea`, `sources/family_uprights.fea`,
  `sources/family_italics.fea`

Each UFO's `features.fea` includes either `family_uprights.fea` (Roman) or
`family_italics.fea` (Italic).

## Supported scripts in this fork

Latin, Greek and Cyrillic. Other upstream script sources and feature files were
removed; see `NOTICE.md` for the upstream source.
