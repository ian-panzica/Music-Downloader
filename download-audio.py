#!/usr/bin/env python3
"""download-audio.py - Download audio from URLs as best-quality MP3."""
import sys
from pathlib import Path

try:
    from yt_dlp import YoutubeDL
except ImportError:
    sys.exit("yt-dlp not found - install with: pip install yt-dlp")

if len(sys.argv) < 2:
    sys.exit(f"Usage: {sys.argv[0]} <url> [more urls...]")

opts = {
    "format": "bestaudio/best",
    "outtmpl": str(Path.home() / "Music" / "yt" / "%(title)s.%(ext)s"),
    "cookiesfrombrowser": ("chrome",),
    "postprocessors": [
        {"key": "FFmpegExtractAudio", "preferredcodec": "mp3", "preferredquality": "0"},
        {"key": "FFmpegMetadata"},
        {"key": "EmbedThumbnail"},
    ],
    "writethumbnail": True,
}

with YoutubeDL(opts) as ydl:
    sys.exit(ydl.download(sys.argv[1:]))
