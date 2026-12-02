#!/bin/zsh
# Writes a still frame of a video as a PNG. Alfred can't show a video file as
# an icon, so the grid and the form use this instead.
# Quick Look handles MP4, MOV and M4V; other formats (WebM) need ffmpeg.
# Writes nothing if no frame could be made.
#
#   thumb.zsh <video> <output.png>

input=$1 output=$2
path=(/opt/homebrew/bin /usr/local/bin $path)

if [[ ${input:e:l} == (mp4|mov|m4v) ]]; then
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  /usr/bin/qlmanage -t -s 512 -o "$tmp" "$input" >/dev/null 2>&1 &
  ql=$!
  # qlmanage can hang on a file it doesn't understand
  ( sleep 5; kill $ql ) >/dev/null 2>&1 &
  watchdog=$!
  wait $ql 2>/dev/null
  pkill -P $watchdog 2>/dev/null
  kill $watchdog 2>/dev/null
  [[ -s "$tmp/${input:t}.png" ]] && mv "$tmp/${input:t}.png" "$output"
fi

if [[ ! -s "$output" ]] && command -v ffmpeg >/dev/null; then
  ffmpeg -v error -y -i "$input" -frames:v 1 -vf "scale='min(512,iw)':-2" "$output" >/dev/null 2>&1
fi
exit 0
