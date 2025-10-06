#!/usr/bin/env bash
set -e
source venv/bin/activate
for f in *.mp4; do
  base="${f%.*}"
  echo "=== Processing $f ==="
  python3 transcribe.py "$f" "${base}.srt"
  ffmpeg -y -i "$f" -vf "subtitles=${base}.srt:force_style='FontName=Arial,Fontsize=28'" -c:a copy "${base}_sub.mp4"
  if [ -f logo.png ]; then
    ffmpeg -y -i "${base}_sub.mp4" -i logo.png -filter_complex "overlay=10:10" -c:a copy "${base}_branded.mp4"
  else
    mv "${base}_sub.mp4" "${base}_branded.mp4"
  fi
  ffmpeg -y -i "${base}_branded.mp4" -vf "crop=ih*9/16:ih:(iw-ih*9/16)/2:0,scale=1080:1920" -c:a copy "${base}_9_16.mp4"
  ffmpeg -y -i "${base}_branded.mp4" -vf "crop='min(iw,ih)':'min(iw,ih)':'(iw-min(iw,ih))/2':'(ih-min(iw,ih))/2',scale=1080:1080" -c:a copy "${base}_1_1.mp4"
  ffmpeg -y -i "${base}_branded.mp4" -c:v libx264 -crf 20 -preset medium -c:a aac -b:a 192k "${base}_16_9.mp4"
  echo "=== Done $f ==="
done
