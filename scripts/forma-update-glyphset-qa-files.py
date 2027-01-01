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

from pathlib import Path

from fontTools.ttLib import TTFont

for font_path in (
    "fonts/static/IrisForma-Bold.ttf",
    "fonts/static/IrisForma-BoldItalic.ttf",
    "fonts/static/IrisForma-Italic.ttf",
    "fonts/static/IrisForma-Medium.ttf",
    "fonts/static/IrisForma-MediumItalic.ttf",
    "fonts/static/IrisForma-Regular.ttf",
    "fonts/static/IrisFormaText-Bold.ttf",
    "fonts/static/IrisFormaText-BoldItalic.ttf",
    "fonts/static/IrisFormaText-Italic.ttf",
    "fonts/static/IrisFormaText-Medium.ttf",
    "fonts/static/IrisFormaText-MediumItalic.ttf",
    "fonts/static/IrisFormaText-Regular.ttf",
    "fonts/variable/IrisForma-Italic[GRAD,opsz,wght].ttf",
    "fonts/variable/IrisForma[GRAD,opsz,wght].ttf",
):
    font = TTFont(font_path)
    font_glyphsetdef = Path(
        "qa/definitions", Path(font_path).with_suffix(".ttf.glyphsetdef").name
    )
    with open(font_glyphsetdef, "w+") as f:
        f.write("\n".join(font.getGlyphOrder()))
        f.write("\n")
