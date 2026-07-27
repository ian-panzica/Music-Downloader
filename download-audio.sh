#!/bin/bash
# download-audio.sh - Download YouTube video audio as MP3

if [ $# -eq 0 ]; then
  echo "Usage: $0 <youtube-url> [more urls...]"
  exit 1
fi

command -v yt-dlp >/dev/null || { echo "yt-dlp not found — install with: brew install yt-dlp"; exit 1; }

yt-dlp -x --audio-format mp3 --audio-quality 0 \
  --embed-metadata --embed-thumbnail \
  --cookies-from-browser chrome \
  -o "$HOME/Music/yt/%(title)s.%(ext)s" "$@"
