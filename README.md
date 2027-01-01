# Iris Forma

[中文](README_zh.md)

Iris Forma is a geometric sans-serif typeface derived from the open-source
[Google Sans](https://github.com/googlefonts/googlesans) project (upstream
v14.000). It is developed in a three-axis design space with separate Roman and
Italic UFO sources and is intended for general-purpose branding, UI and text use.

The initial Iris Forma release focuses on Latin, Greek and Cyrillic scripts.

## Design space

- `wght`: 400 – 700, default 400
- `opsz`: 17 – 18, default 18 (17 is the "Text" design, 18 is the display design)
- `GRAD`: -50 – 200, default 0 (variable font only)

## Sources

- `sources/IrisForma.designspace` — Roman
- `sources/IrisForma-Italic.designspace` — Italic
- 16 UFO masters (8 Roman, 8 Italic)
- `sources/family.fea`, `family_uprights.fea`, `family_italics.fea` — OpenType features

## Build

```sh
uv venv --python 3.12 .venv
uv pip install --python .venv/Scripts/python.exe -r requirements.txt   # Windows
# uv pip install --python .venv/bin/python -r requirements.txt          # macOS/Linux
make build
```

Variable fonts are written to `fonts/variable/`, static instances to
`fonts/static/`, Android and Figma flavours to `fonts/android/` and `fonts/figma/`.
See [`docs/BUILD.md`](docs/BUILD.md) for details.

## Differences from Google Sans

- Renamed family and identifiers to **Iris Forma** (`IRFM` vendor ID).
- Trimmed the source set to Latin, Greek and Cyrillic (Arabic, Hebrew, Armenian,
  Georgian, Ethiopic and the Indic/SE-Asian scripts were removed from this fork).
- Removed Google logo ligatures and PUA glyphs (`G.logo`, `o.logo`, …).
- Build configuration, scripts, QA profiles and metadata updated accordingly.

## License and attribution

Iris Forma is licensed under the SIL Open Font License 1.1, without Reserved
Font Names. See [`OFL.txt`](OFL.txt) and [`NOTICE.md`](NOTICE.md).

Upstream copyright notices are retained:

- Copyright 2025 The Google Sans Project Authors (github.com/googlefonts/googlesans)
- Copyright 2026 The Iris Forma Project Authors

“Google” and “Google Sans” are trademarks of Google LLC. Iris Forma is not
affiliated with or endorsed by Google.
