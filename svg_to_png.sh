#!/bin/bash

# Requires: svg2png (brew install svg2png # https://formulae.brew.sh/formula/svg2png)
# Requires: iconutil (should be installed on an macos system)

# https://gist.github.com/adriansr/1da9b18a8076b0f8a977a5eea0ae41ef

RESOLUTIONS=(
  '16,16x16'
  '32,32x32'
  '48,48x48'
  '128,128x128'
  '256,256x256'
)



for SVG in "$@"; do
    BASE=$(basename "$SVG" | sed 's/\.[^\.]*$//' | tr '[:upper:]' '[:lower:]')
    mkdir -p "$ICONSET_DIR"
    for RES in "${RESOLUTIONS[@]}"; do
        SIZE=$(echo "$RES" | cut -d, -f1)
        LABEL=$(echo "$RES" | cut -d, -f2)

        ICON_DIR="${LABEL}/apps"
        mkdir -p "$ICON_DIR"
        svg2png -w "$SIZE" -h "$SIZE" "$SVG" "${ICON_DIR}/$BASE.png"
    done

    iconutil -c icns "$ICONSET_DIR"
done
