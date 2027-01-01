# Contributing to Iris Forma

Contributions are welcome. Please open an issue or a pull request.

## Font source changes

Beyond the usual changes made in a font editor, the source files follow the
upstream UFO/designspace conventions:

- Run `python3 scripts/forma-normalize-designspace.py` after changing the
  designspace or UFOs.
- Glyph set expectations live in `qa/definitions`. After a successful build of
  all TTFs, run `scripts/forma-update-glyphset-qa-files.py` and review the diff.
- Feature-code changes should be checked against the Fontspector QA suite
  (`make test`). Shaping regression data can be regenerated with
  `qa/update_all_shaping.sh` after building fonts.

## License of contributions

By contributing you agree that your contributions are licensed under the SIL
Open Font License 1.1 (see `OFL.txt`). Source-code scripts in this repository
remain under their original Apache License 2.0 headers where present.
