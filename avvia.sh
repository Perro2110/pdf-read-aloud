#!/usr/bin/env bash
# Avvia Il Lettore in locale e lo apre nel browser.
cd "$(dirname "$0")" || exit 1

PORTA="${PORTA:-8765}"
PIDFILE=".lettore.pid"
URL="http://localhost:$PORTA"

apri() {
  if command -v open >/dev/null; then open "$URL"
  elif command -v xdg-open >/dev/null; then xdg-open "$URL"
  else echo "Apri $URL nel browser."; fi
}

if [ -f "$PIDFILE" ] && kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
  echo "Il Lettore è già in esecuzione: $URL"
  [ -n "$NON_APRIRE" ] || apri
  exit 0
fi

# Solo questa cartella, e raggiungibile solo da questo computer.
nohup python3 -m http.server "$PORTA" --bind 127.0.0.1 >/dev/null 2>&1 &
echo $! > "$PIDFILE"
sleep 1

if ! kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
  rm -f "$PIDFILE"
  echo "Non riesco ad avviare il server: la porta $PORTA è occupata?"
  echo "Prova con un'altra porta:  PORTA=8899 ./avvia.sh"
  exit 1
fi

echo "Il Lettore è in esecuzione: $URL"
echo "Per chiuderlo: ./chiudi.sh"
[ -n "$NON_APRIRE" ] || apri
