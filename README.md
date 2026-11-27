# QuickSwitch

Cambio rapido dei preset comandi volante per **Le Mans Ultimate (LMU)**.

QuickSwitch archivia i tuoi file `direct input.json`, uno per ogni volante o corona, e li sostituisce in LMU con un clic oppure **in automatico quando cambi volante**.

## Novità v0.3.0 — Switch automatico

- **Riconoscimento della periferica**: se un preset è abbinato a una base o a un volante, QuickSwitch lo attiva da solo appena colleghi quella periferica.
- **Tasto firma per le corone**: se cambi solo la corona sulla stessa base (Simagic, Fanatec, Moza, Simucube…), abbini a ogni preset un tasto che esiste solo su quella corona. Monti la corona, premi il tasto e il preset giusto viene caricato.
- **Funziona con tutte le marche**: usa le API standard di Windows, senza driver o SDK del produttore.
- **Protezione in gara**: con LMU aperto i tasti firma vengono ignorati, così non cambi preset per sbaglio.
- **Pulsante AUTO ON/OFF** per attivare o disattivare lo switch automatico.
- Sotto ogni card è indicato il volante abbinato (● verde = collegato).

## Installazione

1. Scarica lo ZIP dell'ultima versione dalla pagina [Releases](../../releases).
2. Estrai la cartella `QuickSwitch` dove preferisci, per esempio sul Desktop.
3. Avvia `QuickSwitch.exe`. Non serve installare Python.

## Primo utilizzo

1. Clicca sui **tre puntini** in alto a destra e scegli **Imposta cartella LMU**. Seleziona la cartella principale di Le Mans Ultimate.
2. Clicca **ADD PRESET**, scegli il file `.json` dei comandi e dagli un nome e, se vuoi, una foto.
3. Rispondi **Sì** alla domanda sull'abbinamento e premi sulla corona il **tasto firma**: un tasto che hanno solo quella corona, tra i tasti 1–32.
4. Ripeti per ogni volante o corona.

Da quel momento:
- **Volanti con basi diverse** → lo switch avviene da solo quando li colleghi.
- **Corone sulla stessa base** → monti la corona e premi il suo tasto firma.
- Il pulsante **SWITCH** funziona sempre anche a mano.

Per abbinare o cambiare il tasto di un preset che hai già: tre puntini sulla card → **🎮 Abbina volante / tasto firma**.

> LMU legge i comandi all'avvio. Cambia preset **prima** di aprire il gioco; se lo cambi a gioco aperto, l'app ti avvisa di riavviare LMU.

## Compilare dai sorgenti

Su Windows con Python installato, lancia `compila.bat`. Lo script crea un ambiente virtuale, installa Pillow e PyInstaller e produce `QuickSwitch_Release.zip`.

## Stack

Python 3 · Tkinter · Pillow · winmm (API Windows per le periferiche di gioco) · PyInstaller
