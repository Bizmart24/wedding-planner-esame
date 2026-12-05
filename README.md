# Wedding planner: progetto d'esame

Presentazione interattiva e preventivo completo per un matrimonio di 100 invitati più 2 sposi in Ticino (Locarnese, Lago Maggiore), con rito simbolico. Fascia di spesa media.

Sposi, invitati, data, tenuta e orari sono di fantasia. I prezzi sono stime di mercato in CHF, IVA 8,1% inclusa, da confermare con le offerte dei fornitori.

## Contenuto

- `index.html`: presentazione interattiva. Copertina animata, concept, preventivo ricalcolabile, menu, mappe del tragitto e della tenuta, schema dei tavoli con i 100 invitati, regia della giornata, piano dei pagamenti.
- `Preventivo-Matrimonio-Giulia-e-Marco.pdf`: versione da stampare, 12 pagine A4.
- `supabase-rsvp.sql`: script per creare la tabella delle risposte degli invitati in Supabase.
- `Preventivo-Matrimonio-Giulia-e-Marco.xlsx`: preventivo con formule, riepilogo per categoria, rate e lista degli invitati per tavolo.

## Totale d'esame

CHF 51'481.95, pari a circa CHF 515 per invitato, su 102 coperti.

Fotografia, video e musica sono preventivi reali dei fornitori, riprodotti nella cartella `assets`. I pacchetti foto sono in euro, convertiti a 0.9232 franchi per euro (cambio del 4 dicembre 2026).

## Pagina online

Con GitHub Pages attivo sul branch `main`: https://bizmart24.github.io/wedding-planner-esame/

## Risposte degli invitati con Supabase

1. Crea un progetto su Supabase.
2. Apri `supabase-rsvp.sql`, sostituisci `CAMBIA-QUESTO-CODICE` con un codice tuo e lancialo nel SQL Editor.
3. In `index.html` compila `SB={url:'',key:''}` con l'indirizzo del progetto e la chiave pubblica `anon`.

Gli invitati possono solo inviare la risposta. La lettura avviene dalla dashboard, con il codice scelto al punto 2. Il codice `2027` della dashboard è solo dimostrativo e non protegge i dati.
