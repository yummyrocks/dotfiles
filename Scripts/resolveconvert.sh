#!/bin/bash

mkdir -p converted

while IFS= read -r -d '' file; do
  rel="${file#./}"
  out="converted/${rel%.*}.mov"
  mkdir -p "$(dirname "$out")"

  ffmpeg -nostdin -i "$file" \
    -c:v dnxhd -profile:v dnxhr_hq \
    -c:a pcm_s16le \
    -pix_fmt yuv422p \
    -y \
    "$out" \
    -loglevel error

  echo "Converted: $rel -> $out"
done < <(find . \
  -path ./converted -prune -o \
  -type f \( -iname '*.mp4' -o -iname '*.mkv' -o -iname '*.avi' -o -iname '*.mov' -o -iname '*.mxf' -o -iname '*.webm' \) \
  -print0)