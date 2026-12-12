#!/bin/bash
# Backup: packt ein Verzeichnis als tar.gz und loescht alte Archive
# Aufruf: ./backup.sh [Quelle] [Ziel] [Tage]
# Standard: /etc/nginx -> ~/backups, Archive aelter als 7 Tage werden geloescht

set -euo pipefail
umask 077

SOURCE="${1:-/etc/nginx}"
DEST="${2:-$HOME/backups}"
KEEP_DAYS="${3:-7}"

NAME="$(basename "$SOURCE")"
TS="$(date -u +%Y%m%d-%H%M%S)"
ARCHIVE="$DEST/$NAME-$TS.tar.gz"

log() {
  echo "$(date -u '+%F %T') $*"
}

if [ ! -d "$SOURCE" ]; then
  log "FAIL Quelle fehlt: $SOURCE"
  exit 1
fi

mkdir -p "$DEST"

if tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE")" "$NAME"; then
  log "OK   Archiv: $ARCHIVE ($(du -h "$ARCHIVE" | cut -f1))"
else
  log "FAIL tar fehlgeschlagen"
  rm -f "$ARCHIVE"
  exit 1
fi

DELETED=$(find "$DEST" -name "$NAME-*.tar.gz" -mtime +"$KEEP_DAYS" -print -delete | wc -l)
log "OK   Rotation: $DELETED alte Archive geloescht (aelter als $KEEP_DAYS Tage)"
