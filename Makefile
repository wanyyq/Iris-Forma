export UV_PYTHON := $(shell cat .github/workflows/python-version.txt)
UV_RUN := uv run --quiet --with-requirements requirements.txt
SUBSETTER = $(UV_RUN) --module fontTools.subset \
	--unicodes="*" \
	--no-ignore-missing-glyphs \
	--notdef-outline \
	--layout-features="*" \
	--name-IDs="*" \
	--name-languages="*" \
	--glyph-names \
	--no-prune-unicode-ranges \
	--recalc-bounds \
	--output-file=$@

SOURCES := $(shell python3 scripts/read-config.py --sources)
FAMILY := $(shell python3 scripts/read-config.py --family)

FONT_BUILD_DIR := fonts
FONT_NAME_UPRIGHT := IrisForma[GRAD,opsz,wght].ttf
FONT_NAME_ITALIC := IrisForma-Italic[GRAD,opsz,wght].ttf

INTERMEDIATE_VARIABLE_DIR := $(FONT_BUILD_DIR)/.intermediate
VARIABLE_UPRIGHT_INTERMEDIATE := $(INTERMEDIATE_VARIABLE_DIR)/$(FONT_NAME_UPRIGHT)
VARIABLE_ITALIC_INTERMEDIATE := $(INTERMEDIATE_VARIABLE_DIR)/$(FONT_NAME_ITALIC)

VARIABLE_BUILD_DIR := $(FONT_BUILD_DIR)/variable
VARIABLE_UPRIGHT_TARGET := $(VARIABLE_BUILD_DIR)/$(FONT_NAME_UPRIGHT)
VARIABLE_ITALIC_TARGET := $(VARIABLE_BUILD_DIR)/$(FONT_NAME_ITALIC)

STATIC_BUILD_DIR := $(FONT_BUILD_DIR)/static
STATIC_UPRIGHTS_TARGETS := $(addprefix $(STATIC_BUILD_DIR)/,IrisFormaText-Regular.ttf IrisFormaText-Bold.ttf IrisFormaText-Medium.ttf IrisForma-Regular.ttf IrisForma-Bold.ttf IrisForma-Medium.ttf)
STATIC_ITALICS_TARGETS := $(addprefix $(STATIC_BUILD_DIR)/,IrisForma-BoldItalic.ttf IrisForma-Italic.ttf IrisFormaText-MediumItalic.ttf IrisFormaText-BoldItalic.ttf IrisFormaText-Italic.ttf IrisForma-MediumItalic.ttf)

ANDROID_BUILD_DIR := $(FONT_BUILD_DIR)/android
VARIABLE_ANDROID_UPRIGHT_TARGET := $(ANDROID_BUILD_DIR)/variable/$(FONT_NAME_UPRIGHT)
VARIABLE_ANDROID_UPRIGHT_CHARACTERS := android/characters-roman-v4.txt
VARIABLE_ANDROID_ITALIC_TARGET := $(ANDROID_BUILD_DIR)/variable/$(FONT_NAME_ITALIC)
VARIABLE_ANDROID_ITALIC_CHARACTERS := android/characters-italic-v4.txt
STATIC_ANDROID_UPRIGHT_TARGETS := $(addprefix $(ANDROID_BUILD_DIR)/static/,IrisFormaText-Regular.ttf IrisFormaText-Bold.ttf IrisFormaText-Medium.ttf IrisForma-Regular.ttf IrisForma-Bold.ttf IrisForma-Medium.ttf)
STATIC_ANDROID_ITALIC_TARGETS := $(addprefix $(ANDROID_BUILD_DIR)/static/,IrisForma-BoldItalic.ttf IrisForma-Italic.ttf IrisFormaText-MediumItalic.ttf IrisFormaText-BoldItalic.ttf IrisFormaText-Italic.ttf IrisForma-MediumItalic.ttf)

FIGMA_BUILD_DIR := $(FONT_BUILD_DIR)/figma

export FONTTOOLS_GPOS_COMPACT_MODE := 5

help:
	@echo "Build targets for Iris Forma"
	@echo
	@echo "  make setup:  Creates .venv and installs pinned build requirements"
	@echo "  make build:  Builds the variable fonts and places them in the fonts/ directory"
	@echo "  make test:   Tests the fonts with Fontspector"
	@echo "  make clean:  Removes build outputs, .venv and tools cache files"

setup:
	uv venv --python $(UV_PYTHON) .venv
	uv pip install --python .venv/bin/python -r requirements.txt

clean:
	rm -rf $(FONT_BUILD_DIR) .venv build.stamp out

#################
# Build targets #
#################

build: build.stamp

build.stamp: requirements.txt sources/config.yaml $(SOURCES)
	@rm -rf $(FONT_BUILD_DIR)/*
	$(UV_RUN) gftools builder sources/config.yaml
	@mkdir -p $(VARIABLE_BUILD_DIR)
	$(UV_RUN) --script scripts/patch-figma-fvar.py \
		$(VARIABLE_UPRIGHT_INTERMEDIATE) \
		--output $(VARIABLE_UPRIGHT_TARGET)
	$(UV_RUN) --script scripts/patch-figma-fvar.py \
		$(VARIABLE_ITALIC_INTERMEDIATE) \
		--output $(VARIABLE_ITALIC_TARGET)
	@touch build.stamp

static: static-upright static-italic
static-upright: $(STATIC_UPRIGHTS_TARGETS)
static-italic: $(STATIC_ITALICS_TARGETS)

$(STATIC_UPRIGHTS_TARGETS): build
	@mkdir -p $(STATIC_BUILD_DIR)
	$(UV_RUN) scripts/internal/cut-instances.py \
		$(VARIABLE_UPRIGHT_INTERMEDIATE) \
		sources/IrisForma.designspace \
		$@
	$(SUBSETTER) $@

$(STATIC_ITALICS_TARGETS): build
	@mkdir -p $(STATIC_BUILD_DIR)
	$(UV_RUN) scripts/internal/cut-instances.py \
		$(VARIABLE_ITALIC_INTERMEDIATE) \
		sources/IrisForma-Italic.designspace \
		$@
	$(SUBSETTER) $@

android: android-vf android-static
android-vf: android-vf-upright android-vf-italic
android-vf-upright: $(VARIABLE_ANDROID_UPRIGHT_TARGET)
android-vf-italic: $(VARIABLE_ANDROID_ITALIC_TARGET)

$(VARIABLE_ANDROID_UPRIGHT_TARGET): build $(VARIABLE_ANDROID_UPRIGHT_CHARACTERS)
	@mkdir -p $(ANDROID_BUILD_DIR)/variable
	$(UV_RUN) android/build-android-vfs.py \
		$(VARIABLE_UPRIGHT_TARGET) \
		$(VARIABLE_ANDROID_UPRIGHT_CHARACTERS) \
		$(VARIABLE_ANDROID_UPRIGHT_TARGET)

$(VARIABLE_ANDROID_ITALIC_TARGET): build $(VARIABLE_ANDROID_ITALIC_CHARACTERS)
	@mkdir -p $(ANDROID_BUILD_DIR)/variable
	$(UV_RUN) android/build-android-vfs.py \
		$(VARIABLE_ITALIC_TARGET) \
		$(VARIABLE_ANDROID_ITALIC_CHARACTERS) \
		$(VARIABLE_ANDROID_ITALIC_TARGET)

android-static: android-static-upright android-static-italic
android-static-upright: $(STATIC_ANDROID_UPRIGHT_TARGETS)
android-static-italic: $(STATIC_ANDROID_ITALIC_TARGETS)

$(STATIC_ANDROID_UPRIGHT_TARGETS): $(VARIABLE_ANDROID_UPRIGHT_TARGET)
	@mkdir -p $(ANDROID_BUILD_DIR)/static
	$(UV_RUN) scripts/internal/cut-instances.py \
		$(VARIABLE_ANDROID_UPRIGHT_TARGET) \
		sources/IrisForma.designspace \
		$@
	$(SUBSETTER) $@

$(STATIC_ANDROID_ITALIC_TARGETS): $(VARIABLE_ANDROID_ITALIC_TARGET)
	@mkdir -p $(ANDROID_BUILD_DIR)/static
	$(UV_RUN) scripts/internal/cut-instances.py \
		$(VARIABLE_ANDROID_ITALIC_TARGET) \
		sources/IrisForma-Italic.designspace \
		$@
	$(SUBSETTER) $@

figma: build
	@mkdir -p $(FIGMA_BUILD_DIR)
	$(UV_RUN) gftools-rename-font $(VARIABLE_UPRIGHT_TARGET) \
		--suffix " Variable" \
		--out $(FIGMA_BUILD_DIR)/IrisFormaVariable[GRAD,opsz,wght].ttf
	$(UV_RUN) gftools-rename-font $(VARIABLE_ITALIC_TARGET) \
		--suffix " Variable" \
		--out $(FIGMA_BUILD_DIR)/IrisFormaVariable-Italic[GRAD,opsz,wght].ttf

all: build static android figma

release: all
	@rm -rf fonts/release
	find $(FONT_BUILD_DIR) -name '*.ttf' -not -path "$(INTERMEDIATE_VARIABLE_DIR)/*" \
		-exec $(UV_RUN) scripts/post_v3.py {} \;

################
# Test targets #
################

test:
	@mkdir -p out/fontspector
	@echo "==================================================="
	@echo " `fontspector -V` checks"
	@echo "==================================================="
	find $(FONT_BUILD_DIR) -name '*.ttf' \
		-not -path "$(INTERMEDIATE_VARIABLE_DIR)/*" \
		-not -path "$(ANDROID_BUILD_DIR)/*" \
		-not -path "$(FIGMA_BUILD_DIR)/*" \
		-print0 \
	| xargs --null $(UV_RUN) fontspector --loglevel warn --succinct --full-lists \
		--profile qa/check-irisforma.toml \
		--plugin qa/check-charset.py,qa/check-fea.py,qa/check-irisforma.py \
		--html out/fontspector/fontspector-irisforma-report.html

#################################
# Working with external vendors #
#################################

STAGING_DIR := sources/staging

vendor-build: vendor-glyphs2designspace
	$(foreach \
		file, \
		$(wildcard $(STAGING_DIR)/*.designspace), \
		$(UV_RUN) fontmake -m $(file) -o variable --output-dir $(STAGING_DIR); \
	)
	@echo "Note: vendor fonts are built with fontmake, not gftools, and so may have some differences as a result"

vendor-glyphs2designspace: $(wildcard sources/*.glyphs)
	$(UV_RUN) scripts/forma-glyphs2ufo.py sources/*.glyphs --target-dir $(STAGING_DIR)

# Export Iris Forma as Glyphs files
ufo2glyphs: $(wildcard sources/*.designspace)
	$(foreach \
		file, \
		$(wildcard sources/*.designspace), \
		$(UV_RUN) scripts/forma-ufo2glyphs.py $(file); \
	)

#################
# Misc. targets #
#################

update-glyphset-expectations:
	$(UV_RUN) scripts/forma-update-glyphset-qa-files.py

update-shaping-expectations:
	$(UV_RUN) bash -c "cd qa && bash update_all_shaping.sh"

shaperglot:
	uvx shaperglot report $(VARIABLE_UPRIGHT_TARGET)

autobase: build
	cargo binstall autobase-cli --no-confirm || cargo install --locked autobase-cli
	autobase --min-max --config sources/autobase.toml --words 1000000 $(VARIABLE_BUILD_DIR)/IrisForma*.ttf

metadata:
	$(UV_RUN) metadata/metadata-builder.py

.PHONY: help setup clean shaperglot test release figma autobase metadata \
update-glyphset-expectations update-shaping-expectations

# Disable built-in rules to speed up source globbing.
MAKEFLAGS += --no-builtin-rules
.SUFFIXES:
