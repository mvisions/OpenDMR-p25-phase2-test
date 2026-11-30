#!/bin/sh
set -eu

firmware_dir=${1:-../firmware}
checksums="$firmware_dir/../SHA256SUMS"

if [ ! -f "$checksums" ]; then
    echo "No se encontró $checksums" >&2
    exit 1
fi

cd "$firmware_dir/.."
sha256sum -c SHA256SUMS
