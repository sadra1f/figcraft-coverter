#!/bin/bash

set -euo pipefail
shopt -s nullglob dotglob

mkdir -p output

for input_file in input/*.fig; do
    [[ -f "$input_file" ]] || continue
    filename="${input_file##*/}"
    figcraft-cli convert "$input_file" "output/${filename%.fig}.figcraft"
done
