# Music-Downloader

Scripts to download music from youtube, tik tok, reddit, etc

All three scripts do the same thing: extract audio from one or more URLs as
best-quality MP3 with embedded metadata and cover art, saved to `~/Music/yt/`.

## Requirements

- [yt-dlp](https://github.com/yt-dlp/yt-dlp) and [ffmpeg](https://ffmpeg.org/)
  - macOS: `brew install yt-dlp ffmpeg`
  - Windows: `winget install yt-dlp Gyan.FFmpeg`
  - Any platform with Python: `pip install yt-dlp` (ffmpeg still needed separately)

## Usage

macOS / Linux (bash):

```sh
./download-audio.sh <url> [more urls...]
```

Windows (PowerShell) — also works on macOS/Linux with `pwsh`:

```powershell
.\download-audio.ps1 <url> [more urls...]
```

Anywhere with Python (most portable):

```sh
python3 download-audio.py <url> [more urls...]
```

## Notes

- All scripts use Chrome cookies (`--cookies-from-browser chrome`) for videos that need a login.
  On Windows, Chrome's cookie encryption (v127+) can break this — if you hit
  cookie errors, close Chrome fully, or switch the flag to
  `--cookies-from-browser firefox`, or remove it if the video doesn't need login.
- On Windows, scripts may be blocked by execution policy. Run once with:
  `powershell -ExecutionPolicy Bypass -File .\download-audio.ps1 <url>`
