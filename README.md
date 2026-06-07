# youtube-mp3

Script em Shell para baixar áudio do YouTube em MP3 com qualidade máxima.

## Requisitos

- macOS com [Homebrew](https://brew.sh)
- `yt-dlp` e `ffmpeg` instalados:

```bash
brew install yt-dlp ffmpeg
```

## Como usar

**Modo interativo** (o script pede o link):
```bash
./youtube-mp3.sh
```

**Passando o link direto:**
```bash
./youtube-mp3.sh "https://www.youtube.com/watch?v=XXXX"
```

**Com pasta de destino personalizada:**
```bash
./youtube-mp3.sh "https://www.youtube.com/watch?v=XXXX" ~/Música
```

O arquivo MP3 é salvo em `~/Downloads/MP3` por padrão, com o nome do vídeo.

## Atalho no terminal

Para rodar de qualquer lugar sem precisar navegar até a pasta:

```bash
echo 'alias yt-mp3="~/IdeaProjects/youtube-mp3/youtube-mp3.sh"' >> ~/.zshrc
source ~/.zshrc
```

Depois é só digitar `yt-mp3` no terminal.

## O que é gerado

- Formato: **MP3**
- Qualidade: **máxima disponível**
- Capa do álbum embutida no arquivo
- Metadados (título, artista) embutidos
