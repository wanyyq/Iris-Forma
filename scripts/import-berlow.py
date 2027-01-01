# flake8: noqa
# Copyright 2021 Google Sans Authors

# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at

#     http://www.apache.org/licenses/LICENSE-2.0

# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

import uuid
from pathlib import Path
from typing import List

from ufoLib2 import Font

MAPPING = {
    "Regular/Iris Forma-opsz17-wght400-GRAD-50.ufo": "IrisForma-opsz17-wght380-GRAD-50.ufo",
    "Regular/Iris Forma-opsz17-wght400-GRAD0.ufo": "IrisForma-opsz17-wght380-GRAD0.ufo",
    "Regular/Iris Forma-opsz17-wght400-GRAD200.ufo": "IrisForma-opsz17-wght380-GRAD200.ufo",
    "Regular/Iris Forma-opsz17-wght700-GRAD0.ufo": "IrisForma-opsz17-wght734-GRAD0.ufo",
    "Regular/Iris Forma-opsz18-wght400-GRAD-50.ufo": "IrisForma-opsz18-wght380-GRAD-50.ufo",
    "Regular/Iris Forma-opsz18-wght400-GRAD0.ufo": "IrisForma-opsz18-wght380-GRAD0.ufo",
    "Regular/Iris Forma-opsz18-wght400-GRAD200.ufo": "IrisForma-opsz18-wght380-GRAD200.ufo",
    "Regular/Iris Forma-opsz18-wght700-GRAD0.ufo": "IrisForma-opsz18-wght734-GRAD0.ufo",
    "Italic/Iris Forma Italic-opsz17-wght400-GRAD-50.ufo": "IrisForma-Italic-opsz17-wght380-GRAD-50.ufo",
    "Italic/Iris Forma Italic-opsz17-wght400-GRAD0.ufo": "IrisForma-Italic-opsz17-wght380-GRAD0.ufo",
    "Italic/Iris Forma Italic-opsz17-wght400-GRAD200.ufo": "IrisForma-Italic-opsz17-wght380-GRAD200.ufo",
    "Italic/Iris Forma Italic-opsz17-wght700-GRAD0.ufo": "IrisForma-Italic-opsz17-wght734-GRAD0.ufo",
    "Italic/Iris Forma Italic-opsz18-wght400-GRAD-50.ufo": "IrisForma-Italic-opsz18-wght380-GRAD-50.ufo",
    "Italic/Iris Forma Italic-opsz18-wght400-GRAD0.ufo": "IrisForma-Italic-opsz18-wght380-GRAD0.ufo",
    "Italic/Iris Forma Italic-opsz18-wght400-GRAD200.ufo": "IrisForma-Italic-opsz18-wght380-GRAD200.ufo",
    "Italic/Iris Forma Italic-opsz18-wght700-GRAD0.ufo": "IrisForma-Italic-opsz18-wght734-GRAD0.ufo",
}

DEFAULT = {
    "IrisForma-opsz17-wght380-GRAD-50.ufo": "IrisForma-opsz17-wght380-GRAD0.ufo",
    "IrisForma-opsz17-wght380-GRAD200.ufo": "IrisForma-opsz17-wght380-GRAD0.ufo",
    "IrisForma-opsz18-wght380-GRAD-50.ufo": "IrisForma-opsz18-wght380-GRAD0.ufo",
    "IrisForma-opsz18-wght380-GRAD200.ufo": "IrisForma-opsz18-wght380-GRAD0.ufo",
    "IrisForma-Italic-opsz17-wght380-GRAD-50.ufo": "IrisForma-Italic-opsz17-wght380-GRAD0.ufo",
    "IrisForma-Italic-opsz17-wght380-GRAD200.ufo": "IrisForma-Italic-opsz17-wght380-GRAD0.ufo",
    "IrisForma-Italic-opsz18-wght380-GRAD-50.ufo": "IrisForma-Italic-opsz18-wght380-GRAD0.ufo",
    "IrisForma-Italic-opsz18-wght380-GRAD200.ufo": "IrisForma-Italic-opsz18-wght380-GRAD0.ufo",
}

STYLE_SUFFIX = {
    "IrisForma-opsz17-wght380-GRAD-50.ufo": "GRAD-50",
    "IrisForma-opsz17-wght380-GRAD200.ufo": "GRAD200",
    "IrisForma-opsz18-wght380-GRAD-50.ufo": "GRAD-50",
    "IrisForma-opsz18-wght380-GRAD200.ufo": "GRAD200",
    "IrisForma-Italic-opsz17-wght380-GRAD-50.ufo": "GRAD-50",
    "IrisForma-Italic-opsz17-wght380-GRAD200.ufo": "GRAD200",
    "IrisForma-Italic-opsz18-wght380-GRAD-50.ufo": "GRAD-50",
    "IrisForma-Italic-opsz18-wght380-GRAD200.ufo": "GRAD200",
}

SOURCE_DIR = Path("../IrisForma-fb/sources/GS Cubic Sources/")
TARGET_DIR = Path("source/IrisForma/")

for src, dst in MAPPING.items():
    source = Font(SOURCE_DIR / src)
    if dst in DEFAULT:
        target = Font(TARGET_DIR / DEFAULT[dst])

        layers_to_delete = []
        for layer in target.layers:
            if layer is target.layers.defaultLayer:
                continue
            if layer.name.startswith(("[", "{")) and ".background" not in layer.name:
                continue
            layers_to_delete.append(layer.name)
        for layer_name in layers_to_delete:
            del target.layers[layer_name]

        if target.info.guidelines:
            target.info.guidelines.clear()

        target.info.styleName += " " + STYLE_SUFFIX[dst]
        target.lib["com.schriftgestaltung.fontMasterID"] = str(uuid.uuid4())
    else:
        target = Font(TARGET_DIR / dst)

    # One intentional kerning change for all masters.
    target.kerning[("public.kern1.period", "public.kern2.quoteright")] = -80

    postscript_names_source = source.lib["public.postscriptNames"]
    postscript_names_target = target.lib["public.postscriptNames"]
    for k, v in postscript_names_source.items():
        if v.startswith("uniE"):
            continue  # Skip PUA names
        if k not in postscript_names_target:
            postscript_names_target[k] = v

    glyph_order: List[str] = target.lib["public.glyphOrder"]
    for glyph in source:
        if glyph.name in {
            "finalpedagesh-hb",
            "pedagesh-hb",
            "shindageshshindot-hb",
            "shindageshsindot-hb",
            "shindagesh-hb",
        }:
            # Upstream is better than downstream.
            continue
        # If source glyph does not exist upstream, just import it wholesale.
        if glyph.name not in target:
            target.layers.defaultLayer.insertGlyph(glyph)
            glyph_order.append(glyph.name)
            continue
        # Otherwise just import width, contours and components.
        target_glyph = target[glyph.name]
        # Glyphs.app convention: marks have a non-zero width to make fiddling
        # easier. The width should be copied into a lib key and then zeroed out
        # for production.
        target_original_width = target_glyph.lib.get(
            "com.schriftgestaltung.Glyphs.originalWidth"
        )
        if target_original_width is not None and glyph.width == target_original_width:
            target_glyph.width = 0
        else:
            target_glyph.width = glyph.width
        target_glyph.contours = glyph.contours
        target_glyph.components = glyph.components

    target.save(TARGET_DIR / dst, overwrite=True)
