#!/bin/bash

set -e

idf_dir=modules/esp_idf
idf_commit=6d853f0525b003afaeaed4fb59a265c8522c2da9

if [ ! -d modules ]; then
    echo "Run this script from the repository root." >&2
    exit 1
fi

if git ls-files --stage -- "$idf_dir" | grep -q '^160000 '; then
    git submodule sync -- "$idf_dir"
    git submodule update --init -- "$idf_dir"
elif [ ! -e "$idf_dir/.git" ]; then
    git clone --branch release/v4.4 https://github.com/espressif/esp-idf.git "$idf_dir"
fi

if ! git -C "$idf_dir" cat-file -e "$idf_commit^{commit}" 2>/dev/null; then
    git -C "$idf_dir" fetch origin release/v4.4
fi
git -C "$idf_dir" checkout --detach "$idf_commit"
git -C "$idf_dir" submodule update --init --recursive

echo "After changing IDF versions, run:"
echo "./modules/esp_idf/install.sh"
echo "source ./modules/esp_idf/export.sh"
