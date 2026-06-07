#!/usr/bin/env bash
# youtube-mp3.sh — baixa áudio do YouTube em MP3
# Uso: ./youtube-mp3.sh [URL] [pasta_destino]

set -euo pipefail

# ── Dependências ──────────────────────────────────────────────────────────────
for cmd in yt-dlp ffmpeg; do
  if ! command -v "$cmd" &>/dev/null; then
    echo "Erro: '$cmd' não encontrado. Instale com: brew install $cmd"
    exit 1
  fi
done

# ── Argumentos ────────────────────────────────────────────────────────────────
if [[ $# -ge 1 ]]; then
  URL="$1"
else
  read -rp "Cole o link do YouTube: " URL
fi

DEST="${2:-$HOME/Downloads/MP3}"
mkdir -p "$DEST"

# ── Download ──────────────────────────────────────────────────────────────────
echo ""
echo "Baixando: $URL"
echo "Destino:  $DEST"
echo ""

yt-dlp \
  --extract-audio \
  --audio-format mp3 \
  --audio-quality 0 \
  --embed-thumbnail \
  --add-metadata \
  --output "$DEST/%(title)s.%(ext)s" \
  --progress \
  "$URL"

echo ""
echo "Concluído! Arquivo salvo em: $DEST"
