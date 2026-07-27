# download-audio.ps1 - Download YouTube video audio as MP3
# Works on Windows PowerShell 5.1+ and PowerShell 7+ (Windows/macOS/Linux)

param(
    [Parameter(Mandatory = $true, ValueFromRemainingArguments = $true)]
    [string[]]$Urls
)

if (-not (Get-Command yt-dlp -ErrorAction SilentlyContinue)) {
    Write-Error "yt-dlp not found - install with: winget install yt-dlp (Windows) or brew install yt-dlp (macOS)"
    exit 1
}

$outDir = Join-Path $HOME "Music/yt"

yt-dlp -x --audio-format mp3 --audio-quality 0 `
    --embed-metadata --embed-thumbnail `
    --cookies-from-browser chrome `
    -o "$outDir/%(title)s.%(ext)s" @Urls
