# Il Lettore

Un lettore di PDF ad alta voce: carichi un PDF e una voce lo legge evidenziando parola per parola. Interfaccia minimale in stile giornale, in bianco e nero. Tutto gira nel browser: i PDF non lasciano mai il dispositivo.

## Avvio rapido

Serve solo Python 3 (già presente su macOS e Linux). Dalla cartella del progetto:

```bash
./avvia.sh
```

avvia l'app e la apre nel browser. Per chiuderla:

```bash
./chiudi.sh
```

Se la porta 8765 è occupata, scegline un'altra: `PORTA=8899 ./avvia.sh`.

## Uso

- Trascina un PDF nella pagina, oppure fai clic per sceglierlo.
- **Leggi / Pausa** (o barra spaziatrice); frecce ← → per saltare di frase.
- Clic su una parola per far partire la lettura da lì.
- Lingua (italiano o inglese), voce e velocità si scelgono dalla barra in basso.

I PDF scansionati (solo immagini, senza testo selezionabile) non sono supportati.

## Voci

- **Open source (Piper)**: voce neurale eseguita nel browser. Al primo uso scarica il modello (circa 60 MB) da Hugging Face e lo conserva nel browser. L'evidenziazione delle parole è stimata sulla durata di ogni frase. Funziona solo se la pagina è servita via http(s).
- **Di sistema**: le voci installate sul dispositivo. L'evidenziazione è esatta, ma la voce cambia da un dispositivo all'altro.

## Pubblicazione

L'app è un unico file, `index.html`: basta attivare GitHub Pages sul repository (Settings → Pages → ramo `main`).

Aprendo `index.html` con doppio clic funzionano solo le voci di sistema: per la voce Piper usa `./avvia.sh` o la pagina pubblicata.

## Crediti e licenze

- Codice dell'app: licenza MIT (vedi `LICENSE`).
- [PDF.js](https://mozilla.github.io/pdf.js/) (Apache 2.0) per l'estrazione del testo.
- [vits-web](https://github.com/diffusionstudio/vits-web) (MIT) e [Piper](https://github.com/rhasspy/piper) per la sintesi vocale.
- I modelli delle singole voci Piper hanno ciascuno la propria licenza: vedi [piper-voices](https://huggingface.co/rhasspy/piper-voices).
