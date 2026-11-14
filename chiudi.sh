#!/usr/bin/env bash
# Chiude Il Lettore avviato con ./avvia.sh
cd "$(dirname "$0")" || exit 1

PIDFILE=".lettore.pid"

if [ -f "$PIDFILE" ] && kill "$(cat "$PIDFILE")" 2>/dev/null; then
  echo "Il Lettore è stato chiuso."
else
  echo "Il Lettore non era in esecuzione."
fi
rm -f "$PIDFILE"
