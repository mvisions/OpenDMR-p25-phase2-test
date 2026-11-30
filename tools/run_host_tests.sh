#!/bin/sh
set -eu

source_dir=${1:-../../OpenDMR-p25-0.10.2}

if [ ! -f "$source_dir/p25/c/build.sh" ]; then
    echo "No se encontró el árbol fuente OpenDMR en: $source_dir" >&2
    echo "Pasa como primer argumento la ruta de OpenDMR-p25-0.10.2." >&2
    exit 1
fi

cd "$source_dir/p25"
sh c/build.sh
./bin/p25_frame_test.exe
