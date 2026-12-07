#!/bin/bash
# Organiza arquivos de uma pasta por tipo e registra em um log

PASTA="$1"

if [ -z "$PASTA" ] || [ ! -d "$PASTA" ]; then
  echo "Uso: ./organizar.sh <pasta>"
  exit 1
fi

LOG="organizar.log"

for arquivo in "$PASTA"/*.*; do
  [ -f "$arquivo" ] || continue
  ext="${arquivo##*.}"
  mkdir -p "$PASTA/$ext"
  mv "$arquivo" "$PASTA/$ext/"
  echo "$(date '+%Y-%m-%d %H:%M:%S') - movido: $(basename "$arquivo") -> $ext/" >> "$LOG"
done

echo "Pronto! Veja o log em $LOG"
