#!/bin/bash
# Healthcheck: Festplatte, Arbeitsspeicher, Dienste, Log
# Aufruf: ./healthcheck.sh [Grenze in Prozent, Standard 80]

set -uo pipefail

THRESHOLD="${1:-80}"
MIN_MEM_MB=200
SERVICES="ssh nginx cron"
STATUS=0

log() {
  echo "$(date -u '+%F %T') $*"
}

check_disk() {
  local usage
  usage=$(df --output=pcent / | tail -n 1 | tr -dc '0-9')
  if [ "$usage" -ge "$THRESHOLD" ]; then
    log "FAIL Disk /: ${usage}% (Grenze ${THRESHOLD}%)"
    return 1
  fi
  log "OK   Disk /: ${usage}%"
}

check_memory() {
  local avail
  avail=$(free -m | awk '/^Mem:/ {print $7}')
  if [ "$avail" -lt "$MIN_MEM_MB" ]; then
    log "FAIL RAM frei: ${avail} MB (Minimum ${MIN_MEM_MB} MB)"
    return 1
  fi
  log "OK   RAM frei: ${avail} MB"
}

check_service() {
  if systemctl is-active --quiet "$1"; then
    log "OK   Dienst $1"
  else
    log "FAIL Dienst $1"
    return 1
  fi
}

check_log() {
  local errors
  errors=$(journalctl -p err --since "1 hour ago" -q --no-pager | wc -l)
  if [ "$errors" -gt 0 ]; then
    log "WARN Log: ${errors} Fehler in der letzten Stunde"
  else
    log "OK   Log: keine Fehler in der letzten Stunde"
  fi
}

check_disk || STATUS=1
check_memory || STATUS=1
for SERVICE in $SERVICES; do
  check_service "$SERVICE" || STATUS=1
done
check_log

if [ "$STATUS" -eq 0 ]; then
  log "Ergebnis: OK"
else
  log "Ergebnis: FEHLER"
fi
exit "$STATUS"
