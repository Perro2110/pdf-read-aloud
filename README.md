# Il Lettore

A PDF reader that reads aloud. You load a PDF and a voice reads it, highlighting each word as it goes. The look is that of a newspaper, black and white and minimal.

Everything runs in the browser: your PDFs never leave the device. The interface is in Italian; it reads Italian and English.

## Quick start

You only need Python 3. From the project folder:

```bash
./avvia.sh     # start the app and open it in the browser
./chiudi.sh    # close it
```

If port 8765 is taken, choose another one: `PORTA=8899 ./avvia.sh`.

## Use

- Drag a PDF onto the page, or click to choose one.
- **Leggi / Pausa** or the space bar plays and pauses. The ← and → keys skip a sentence.
- Click a word to start reading from there.
- Language, voice and speed are in the bar at the bottom.

Scanned PDFs, which are only images with no selectable text, are not supported.

## Voices

- **Open source (Piper)**: a neural voice that runs in the browser. The first time, it downloads the model (about 60 MB) from Hugging Face and keeps it in the browser. Word highlighting is estimated from the length of each sentence. It only works when the page is served over http(s).
- **System**: the voices installed on your device. Highlighting is exact, but the voice changes from one device to another.

## Publish it

The app is a single file, `index.html`. Turn on GitHub Pages for the repository (Settings → Pages → branch `main`) and it is online.

If you open `index.html` with a double click, only the system voices work. For Piper, use `./avvia.sh` or the published page.

## Credits and licences

- The app's code is under the MIT licence, see [`LICENSE`](LICENSE).
- [PDF.js](https://mozilla.github.io/pdf.js/) (Apache 2.0) extracts the text.
- [vits-web](https://github.com/diffusionstudio/vits-web) (MIT) and [Piper](https://github.com/rhasspy/piper) make the speech.
- Each Piper voice model has its own licence, see [piper-voices](https://huggingface.co/rhasspy/piper-voices).
