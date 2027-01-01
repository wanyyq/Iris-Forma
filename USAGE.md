# How to Use Iris Forma

Iris Forma ships Roman and Italic variable fonts with three axes
(`opsz`, `wght`, `GRAD`) and static instances.

## OpenType features

### Standard ligatures (`liga`, on by default)

Latin ligatures such as `f_f`, `f_i`, `f_f_i`, `f_l`, `f_t`.

### Discretionary ligatures (`dlig`)

Additional historical/stylistic ligatures defined in the source.

### Small caps (`smcp`, `c2sc`)

Small-capital forms for Latin, Greek and Cyrillic, including localized forms.

### Capitals (`case`)

Case-sensitive punctuation and symbols for all-caps setting.

### Figures

- `lnum` / `pnum` — lining proportional figures
- `tnum` — tabular figures
- `zero` — slashed zero
- `frac`, `numr`, `dnom` — fractions
- `sups`, `subs`, `sinf` — superiors, inferiors and scientific inferiors
- `ordn` — ordinals

### Localization (`locl`)

Language-specific forms, including Serbian/Macedonian Cyrillic, Dutch IJ and
other localized Latin/Cyrillic/Greek variants.

### Contextual alternates (`calt`, `jalt`)

Contextual substitutions (e.g. punctuation spacing and case interaction).

### Stylistic sets (`ss01`–`ss09`)

Alternate glyph designs defined in `sources/family.fea`.

### Kerning and mark positioning

Class kerning, mark (`mark`) and mark-to-mark (`mkmk`) positioning are generated
from the UFO sources.


### Mathematical and chemical symbols

Included in the current release:

- Operators and relations: `≡`, `∓`, `∼`, `≪`, `≫`, `∴`, `∵`, `∘`, `∙`, `∗`, `⊥`, `∠`, `∇`, `⋮`, `⋱`, `‖`, `∣`, `∤`, `∥`, `∖`, `∅`
- Sets and logic: `∈`, `∉`, `∋`, `∪`, `∩`, `⊂`, `⊃`, `⊆`, `⊇`, `∀`, `∃`, `∄`, `∧`, `∨`, `⊕`, `⊗`
- Arrows: `← ↑ → ↓ ↔ ↕ ⇐ ⇒ ⇔ ↦ ⇅ ⇄ ⇌ ⇋`
- Superscripts/subscripts: `⁺ ⁻ ⁼ ⁽ ⁾ ⁿ` and `₊ ₋ ₌ ₍ ₎`
- Other characters: `ℎ`, `ℏ`, `ℓ`, `℮`, `°`, `′`, `″`, `℃`, `℉`

Chemistry notes: use `⇌`/`⇋` for equilibrium, `→`/`←` for reaction
direction, `↑`/`↓` for gas/precipitate, `Δ` for heating, `·` for hydrate dots,
`≡` for triple bonds, and superscript `⁺`/`⁻` for ionic charges.

## Notes

The Google logo ligatures and PUA glyphs (`G.logo`, `ologo`, …) that existed in
upstream Google Sans are intentionally not part of Iris Forma.
