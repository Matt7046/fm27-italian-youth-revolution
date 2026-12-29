# Manuale XML · Italian Youth Revolution

**Nomi della 1.1.** Nel campo Titolo dell’Editor usa `FM27 Italian Youth Revolution 1.1`. Salva e rinomina il file su disco come `110-FM27-Italian-Youth-Revolution.fmf`. Verifica il titolo interno nel selettore di una nuova carriera e l’ordine dei file se installi altre mod.

La base pubblicata è la **V.1.00.0** di Matt7046. La sezione seguente documenta la candidata **V.1.01.0**. Leggi i valori `large` e gli ID dall’esportazione dell’Editor della versione da modificare.

## FM27 · 1.1 · Primavera 3 e Primavera 4 nelle Regole avanzate

Nel database FM27 2700 il «Campionato Berretti» (ID 43344142) è la competizione madre della Primavera 3. La Lega Pro ha introdotto Primavera 3 e Primavera 4 con la riforma della Berretti. La mod usa il nome «Campionato Primavera 3» sullo stesso ID per preservare i riferimenti e lo storico. I gironi C–G di Primavera 3 sono già disattivati nel database di partenza. [Comunicato FIGC 109/A](https://www.lega-pro.com/com/2021-56L.pdf#page=1)

In FM28 ricontrolla le 24 iscrizioni native di Primavera 3 e le 22 di Primavera 4 prima di assegnare le affiliate U20 ai gironi. Le iscrizioni appaiono in **Database → Competizioni → Teams Including Child Comps → Squadre di riserva**. Per sostituire una riserva interna con l’affiliata dello stesso club, imposta la riserva originale come inutilizzata e svuota la sua divisione in **Società → Squadre di riserva → Squadre riserve da creare**. Mantieni separata l’iscrizione dell’affiliata. Nell’XML di FM27 la coppia di modifiche usa la proprietà `1129542259`. Esporta la riga dall’Editor di FM28 per recuperare gli identificatori corretti di divisione e stadio.

La 1.1 registra le due divisioni nelle competizioni nazionali e lascia Primavera 3 e 4 fuori dai livelli allenabili. Verifica in una nuova carriera le 12/12 e 11/11 affiliate, il calendario a doppio girone e gli incarichi disponibili. Tra Primavera 1 e 2 si scambiano tre squadre per direzione. Tra 2 e 3 e tra 3 e 4 se ne scambiano due per direzione. Gli spareggi di Primavera 3 e 4 accoppiano 2ª–5ª e 3ª–4ª tra le eleggibili del girone. La prima eleggibile entra in finale e la meglio classificata gioca il ritorno in casa. Verifica anche le presenze ufficiali lette da Youth Intake Live 0.21.

La 1.1 conserva il palmarès nativo della Youth League e corregge l’anno 2025 nel record della competizione attiva. Le regole di partecipazione e il calendario UEFA provengono dalla 1.00.0. In una nuova carriera salva e ricarica prima di usare **Continua**, poi verifica le gare di Youth League delle Under 19 spagnole e portoghesi. Lo svuotamento dello storico nativo descritto nella prova V.1.01.0 qui sotto appartiene a quella prova.

## FM27 · V.1.01.0 · Albi d’oro giovanili e migrazione a FM28

La V.1.01.0 corregge i palmarès senza cambiare selettori o calendari. Il Viareggio resta Under 18. Lo storico delle italiane in UEFA Youth League e NextGen Series va invece alle Under 20. Si lavora nella sezione **Database → Competizioni → Storia**, distinta dalle regole avanzate che scelgono le partecipanti.

| Competizione | Operazione |
| --- | --- |
| Torneo di Viareggio | Il record giocabile FM27 (DBID 2000590545) conserva tutte le 78 righe dell’export originale, con 172 piazzamenti di 27 club italiani collegati alle loro Under 18. Conserva gli storici esteri. Il record disattivato (43131832) riceve uno storico vuoto prima del flag di rimozione. |
| UEFA Youth League | Conserva lo storico sul record usato dalle regole attive. Il Milan 2023/24 resta finalista come Under 20. La riga Barcellona–Trabzonspor ha anno finale 2025. Svuota lo storico della versione disattivata (214404). |
| NextGen Series | Sostituisci lo storico sul record originale (209137), che resta inattivo. Il titolo 2011/12 appartiene all’Inter Under 20. Conserva i due podi del database di partenza. |
| Campionato Nazionale Under 18 Serie A e B | Popola la competizione principale delle finali (2000590558 in FM27) con i soli vincitori FIGC. I singoli gironi non ricevono lo scudetto. |

I campioni da registrare sono Genoa (2020/21), SPAL (2021/22 e 2022/23), Genoa (2023/24), Torino (2024/25) e Inter (2025/26), tutti in Under 18. La stagione sperimentale 2019/20 è senza titolo. Per i due scudetti della SPAL la V.1.01.0 usa una squadra storica separata, senza iscrizioni o affiliazioni, perché il database non ha più la SPAL Under 18 e Ars et Labor Ferrara è una società distinta. Consulta [l’albo FIGC 2020/21–2024/25](https://www.figc.it/it/giovani/news/under-18-professionisti-il-torino-fa-la-storia-2-1-alla-roma-ai-supplementari-e-il-primo-scudetto-vegliato-uvyajit9), [il titolo FIGC 2025/26](https://www.figc.it/it/giovani/news/under-18-professionisti-inter-campione-ditalia-3-0-al-bologna-ai-rigori-al-dino-manuzzi-xhp8y7mx) e [l’archivio UEFA 2024/25](https://www.uefa.com/uefayouthleague/history/2025/).

### Classifiche storiche di Under 18 e Primavera

In **Database → Squadre → Storia → Storia dei campionati** si registrano le classifiche della stagione regolare della singola affiliata. La prima candidata aggiunge 302 stagioni-squadra a 82 affiliate. La candidata estesa aggiunge quattro righe per Latina e Mantova Under 20 con le divisioni native Primavera 3. Colloca le nuove liste storiche dopo la creazione delle affiliate nel blocco delle modifiche, altrimenti l’Editor può ignorarle. Copre le sei edizioni Under 18 dal 2020/21 al 2025/26 e le quattro edizioni di Primavera 1 e Primavera 2 dal 2022/23 al 2025/26. Ogni riga conserva posizione, numero di squadre, partite, punti, vittorie, pareggi, sconfitte, gol fatti e subiti della classifica pubblicata. Sono dati distinti dall’albo d’oro che assegna il titolo dopo i playoff. La Serie C Under 18 della mod e le affiliate senza classifiche verificabili non ricevono dati fittizi. In una variante da collaudare, le tre stagioni della Feralpisalò in Primavera 2 sono associate a Union Brescia Under 20 per continuità di matricola. Lo storico del vecchio Brescia resta sulla sua affiliata. La riga della Viterbese resta senza assegnazione nel CSV. [FIGC, comunicato 238/AA](https://files.figc.it/version/c%3AYWQ0ODk1MjgtYzY3MC00%3ANWQ0NTllYjctNDJhYy00/238%20-%20ART%20126%20CGS%20-%20LEALI%20-%20UNION%20BRESCIA.pdf#page=1)

L’export FM27 usa la tabella club `3` e la proprietà `1131178099`. Esporta una lista completa di prova per ricontrollare la struttura di `new_value`. Ricostruisci i collegamenti a società madre e divisione prima di importare. Più record possono aver avuto lo stesso nome durante la lavorazione del database. Conserva gli storici già presenti quando aggiungi stagioni e verifica che vittorie, pareggi e sconfitte tornino con le partite. La stagione termina nell’anno del campo `year`. Fonti principali per le Under 18: [FIGC 2024/25](https://files.figc.it/version/c%3AY2RkMmRhNGItNDNlMC00%3AYjE1NTNmOTktODA1Ni00/cu141-risultati-gare-dal-17-al-18-05-2025.pdf#page=13) e [FIGC 2025/26](https://files.figc.it/version/c%3ANmUzYTk0NGYtNDc2NC00%3AYmRhMzU3YzUtZjQwMS00/c.u.157%20-%20risultati%20gare%20del%2030%20e%2031-05-2026.pdf#page=10). Il CSV conserva una fonte per ogni riga. Per il Crotone Primavera 2 2024/25, le 17 sconfitte sono verificate sulla [classifica di Romagna Sport](https://www.romagnasport.com/tuttocalcio/classifica.php?anno=2024&gir=891).

Per ripetere il collaudo in FM28, controlla il grafico storico e la scheda **Storia → Record assoluti** delle affiliate nella nuova carriera. Poi passa la chiusura del campionato con una Under 18 e una Primavera gestite dal giocatore. Confronta gli avvisi di punti e gol con lo storico importato. I totali reali provengono da campionati con un numero di gare che può differire dalla mod. Per esempio, l’Inter Under 18 fece 41 punti e segnò 46 gol in 20 partite nel 2020/21. La serie storica include anche questa stagione breve. [Comunicato FIGC 2020/21](https://www.figc.it/media/141597/cu134.pdf#page=8)

In FM27 la candidata completa ha superato 8 verifiche su 8 nell’Editor e ha avviato una nuova carriera. I record dell’Inter Under 18 mostrano da 41 a 81 punti e da 46 a 92 reti segnate. Quelli dell’Inter Under 20 mostrano da 55 a 74 punti e da 53 a 71 reti segnate. Nel primo collaudo, con due stagioni storiche Under 18 e quattro Primavera già importate, l’Inter Under 18 è arrivata quinta con 39 punti in 24 partite. Nella ricerca dei messaggi al 30 giugno 2027 compariva un avviso di record sui pareggi, senza avvisi di record su punti e reti. Questo caso copre una stagione senza vittoria del campionato.

Nella prova della candidata completa, due allenatori sono subentrati il 13 aprile 2027 e hanno simulato fino al 30 giugno. Il Bologna Under 20 ha vinto la Primavera 1 dopo aver chiuso la stagione regolare con 68 punti e 52 gol subiti in 38 gare. L’Atalanta Under 18 ha vinto il suo girone con 58 punti e 17 gol subiti in 24 gare. Il titolo nazionale Under 18 è andato alla Juventus. Nelle due caselle non sono comparsi il record negativo di punti né il doppio avviso sui gol subiti. FM ha definito «record negativo» le zero sconfitte dell’Atalanta, pur riportando correttamente il dato. Ha inoltre trattato il Girone A della mod come una prima stagione ai fini del record di piazzamento. Il salvataggio di prova è `Collaudo 1010 Completo.fm`.

Come controllo senza record, nella carriera `Collaudo 1010 Fiorentina.fm` la Fiorentina Under 20 ha chiuso terza con 64 punti, 62 gol fatti e 42 subiti in 38 gare. I tre valori rientrano negli intervalli storici rispettivi (37–69, 52–77, 35–54). Al 30 giugno 2027 le ricerche «record», «punti» e «gol subiti» nella sua casella erano vuote. Il Monza Under 20 ha chiuso 14º con 52 punti e nessun avviso di record di squadra. L’unico avviso riguardava la media voto individuale di Mathis Mout. Il Sassuolo Under 20, in una copia separata, ha ricevuto un avviso corretto per i 50 gol segnati contro un minimo storico di 51.

Il controllo per ID di società madre copre tutte le partecipanti alla Primavera 1 della prima stagione con almeno una classifica storica, 30 partecipanti su 32 in Primavera 2 e 23 su 40 in Under 18 A/B. Latina e Mantova erano in Primavera 3 nel 2025/26. Gli Under 18 di Serie C sono un’estensione della mod. La FIGC organizza per la Serie C il campionato Under 17. Mantieni distinte le categorie quando confronti gli archivi. [Lega Pro](https://www.lega-pro.com/com/2526-67PR3.pdf) · [FIGC](https://www.figc.it/it/full-html?path=/giovani/competizioni/competizioni-giovanili-maschili)

Per le prime squadre controlla prima le stagioni già incluse nel database. L’Inter ha 82 righe native e il Vado ne ha 58. L’Editor esporta una modifica puntuale del Vado 2023/24 con `new_value` di tipo `record`, `lsop=1`, `id=1886151033` e `olvl` per identificare la riga originale. Il cambio porta le partite da 39 a 38 (17 vittorie, 14 pareggi, 7 sconfitte), come da LND, conservando il resto dello storico. Per correggere dati senior usa un export di riferimento della versione in corso. [Classifica definitiva LND 2023/24](https://tccdb-storage.tcccdn.com/storage/documenti/88/8889ccf0b19c6ad4dd9623a4bebefd56.pdf#page=3)

### Come rifarlo in FM28

1. Apri un database base pulito. Identifica prima i record delle coppe, le vecchie edizioni inattive e le affiliate U18/U20. Le traduzioni possono chiamare il Viareggio «Coppa Internazionale Giovanile» e la NextGen «Euro Coppa Under 20».
2. Per recuperare lo storico originale, duplica la competizione in una sessione di lavoro, copia **Storia** dall’originale, incollala sulla copia ed esporta in XML. Recupera solo l’elenco, lasciando fuori il record temporaneo.
3. Verifica gli identificativi della nuova versione. In FM27 la proprietà dello storico è `1667789684`. Inserisci l’elenco completo sotto l’identificativo `db_unique_id` effettivo della competizione. Risolvi i riferimenti `Ttea` delle affiliate dal loro collegamento alla società madre e dagli export della stessa versione. Lo stesso DBID visibile non rende intercambiabili due riferimenti `large`. Per le coppe sostituite, scrivi lo storico vuoto sulla vecchia competizione e lo storico corretto sulla competizione attiva.
4. Verifica tutte le regole nell’Editor, salva l’FMF verificato e avvia una nuova carriera con un solo file della mod. Controlla l’albo d’oro della competizione e i palmarès di prima squadra, U20 e U18. Per il Viareggio controlla le otto vittorie storiche dell’Inter Under 18 e il titolo 1975 del Napoli Under 18. Controlla anche il Milan Under 20 per la Youth League 2024, l’Inter Under 20 per la NextGen 2012 e le sei stagioni del campionato Under 18. La modifica pre-partita richiede una nuova carriera.

## FM27 · V.1.00.0 · XML e collaudo

Usa `100-FM27-Italian-Youth-Revolution.fmf` per giocare. L’XML completo nello ZIP contiene 154.931 modifiche e 75 blocchi di regole avanzate. La copia GitHub riduce i rientri per rientrare nel limite dei file. Mantieni l’ordine delle regole, degli elementi e degli attributi dell’export.

I campionati Under 18 di Serie A/B e Serie C sostituiscono le competizioni Under 17 per il gioco. I vecchi ID conservano lo storico e sono inattivi. Il torneo amichevole Primavera inizia il 30 luglio con cinque giornate. Il confronto dei calendari verifica che termini prima delle gare ufficiali. Le italiane vanno in Youth League con le affiliate Under 20. Per aggiungere le Under 18 interne in altri paesi, carica un database pulito e aggiungi le regole della nazione. Seleziona il campionato già esistente, verifica l’export separato e aggregalo dopo il file italiano. In partita controlla l’età, la squadra effettiva usata in coppa e l’eventuale presenza di una squadra B.

Tieni distinti AC San Marino Calcio e San Marino Academy, inclusi gli incarichi registrati sul club madre. La presenza dei giocatori grigi alla Academy dipende anche dalle nazioni caricate.

[Youth Intake Live 0.18.0](https://colorsdev.tech/fm27-youth-intake-live/#guida) riunisce i passaggi fuori età, la leva e i portieri il 30 luglio. Gli svincoli CPU partono dal primo salvataggio utile dal 1° giugno, compresi gli autosalvataggi. Dopo la ricarica verifica di nuovo le operazioni ancora applicabili. Il [collaudo ventennale](COLLAUDO-100-2026-2046.md) usa un solo FMF, un allenatore disoccupato e FM Academy Manager disattivato.

## FM27 · V.0.96.0 · XML e collaudo

L’XML completo nello ZIP contiene 154.699 modifiche e 51 file di regole. La copia nel repository riduce il rientro delle righe per rientrare nel limite di GitHub. Gli elementi, gli attributi e l’ordine sono stati confrontati con l’esportazione dell’Editor. Il file da usare in gioco è `096-FM27-Italian-Youth-Revolution.fmf`.

La leva italiana si svolge a luglio. La versione conserva la struttura nazionale Under 18 introdotta nella V.0.95.0. Le affiliate Under 20 italiane entrano in UEFA Youth League e quelle Under 18 al Viareggio. Per San Marino, tenere separate AC San Marino Calcio e San Marino Academy e verificare la squadra effettiva oltre al club datore di lavoro. Se il campionato sammarinese è spento, FM può usare giocatori grigi nelle squadre della Academy.

Il plugin facoltativo Youth Intake Live 0.17.0 riconosce le regole del database quando apre una copia YIL. Il 30 luglio unisce i passaggi fuori età, la destinazione della leva e la copertura portieri. La revisione dei contratti parte dal primo salvataggio utile dal 1° giugno, compresi gli autosalvataggi normali di FM. Usa la [guida italiana](https://colorsdev.tech/fm27-youth-intake-live/#guida) e il [collaudo decennale](COLLAUDO-096-2026-2036.md) per riprodurre le verifiche.

## Percorso di verifica verso la V.1.0

Nella V.0.96.0 verificare i passaggi degli U18 fuori età, i rientri indesiderati dalla Primavera, il recupero dei portieri dalle altre rose e la generazione di un portiere in leva quando manca in tutta la società. Le funzioni dinamiche dipendono da Youth Intake Live. La prova N precede queste modifiche. Usare le eventuali V.0.97, V.0.98 e V.0.99 per altri problemi emersi nei collaudi. Riservare la compatibilità con FM Academy Manager alla V.1.0, da mantenere stabile a lungo.

## FM27 · V.0.96.0 · Prova locale N, staff e San Marino Academy

La V.0.95.0 era la base all’avvio della prova. La prova N è una variante sperimentale con 154.697 modifiche XML. Conservare insieme "096-Staff-N.xml" e "096 - Italian Youth Revolution V.0.96.0 - Staff N.fmf". La prova usa il solo FMF N in una nuova carriera, con database grande, Italia maschile fino all’U18 C e filtri aggiuntivi per residenza, nazionalità e massima serie di San Marino. La lega sammarinese non è giocabile. L’Editor non ha mostrato una conferma finale leggibile. Il gioco ha caricato gli otto livelli italiani.

**Staff all’avvio.** Individuare prima la squadra effettiva dell’incarico e poi il datore di lavoro. Il contratto può restare alla madre. Verificare anche gli incarichi secondari. Ogni squadra richiede allenatore, vice, preparatore, preparatore portieri, preparatore atletico, fisioterapista, osservatore e analista. Contare Milan Futuro una sola volta tra le U23 e la D. La verifica iniziale copre 315 squadre e 2.520 ruoli. I 31 interventi comprendono 28 sostituzioni di profili fittizi. Restano 765 profili inventati, nessuno come allenatore principale. Al 10 agosto 2031 si leggono 1655 ruoli su 2520 in 315 squadre, di cui 77 complete. Il ricambio delle squadre e le scadenze richiedono una verifica periodica. Se il lettore vede solo la società madre, controllare l’incarico in gioco prima di aggiungere una persona.

**Academy.** Mantenere separati AC San Marino Calcio (2000113410) e San Marino Academy (60021565). Nell’Academy la U22 conserva 29 dei 42 giocatori iniziali. La U18 (2000782836) riceve i 13 nati dal 2009, compreso un portiere, con contratto alla madre. La U20 (2000787238) resta fuori dai campionati attivi. Tutti i 13 hanno giocato nella prima stagione. Verificare a ogni cambio di stagione la soglia dell’anno di nascita, pari all’anno iniziale della stagione meno 17. Al 10 agosto 2031 sono assegnati 11 giocatori alla U18, di cui 0 in età. Nell’intero club ne risultano 4 in età, con 0 portieri. La distribuzione iniziale lascia aperto il problema del ricambio. In gioco al 10 agosto 2031 la lista U18 mostra 33 nomi, compresi quelli in grigio. Gli 11 identificati nel salvataggio sono dieci nati nel 2009 e uno nel 2010. Gli elenchi dello staff U18 e U20 sono vuoti. Per la prima squadra FM mostra il presidente, un dirigente e il medico sociale.

**Prova di cinque stagioni.** Carriera disoccupata dal 31 agosto 2026 al 10 agosto 2031, Youth Intake Live 0.16.1, 21 copie analizzate. Superati 275 controlli su 275 relativi alle competizioni. Le 21 copie conservano le 4.496 U18, le 4.495 U20 e i 92 ID dei loghi previsti. Le 180 società della fase campionato di Champions coincidono con le rispettive società madri in Youth League. Nessuna squadra B in Youth League e nessuna prima squadra nei gironi U18. In 3 stagioni almeno una U23 ha partecipato alla B. Con Inter U23 e Juventus Next Gen in B, i gironi U18 A e B sono stati da 12, 13 e 13. Nessuna gara nei nove ID U17 originari. Nessun fuori età riconosciuto nei 5442 referti leggibili su 6508 gare U18. I quattro club con U23 hanno ricevuto 306 nuovi U18 in cinque leve e i primi riscontri di luglio confermano 929 passaggi nelle 37 società.

**Ricambio e contratti.** Confrontare lo stesso ID tra giugno e la prima copia estiva. La soglia è passata dal 2013 al 2014. In cinque delle sei società prive di portieri idonei, quello di giugno è rimasto al club e ha superato il limite. Per la San Marino Academy la carenza era già presente. In 12 U18 su 97 ci sono meno di undici giocatori in età e in 19 manca il portiere in età. Altre rose del club coprirebbero numericamente otto e tredici casi rispettivamente. Distinguere le richieste di svincolo dagli esiti. Su 1.443 richieste confrontabili, 1.370 giocatori risultano senza società e scadenza, 62 in un altro club e 11 indeterminati. Altre 533 richieste del 10 agosto attendono una copia successiva. Nessun portiere in età U18 tra le 103 richieste per portieri.

**Limiti della lettura.** Al termine 11 rose U18 hanno meno di 11 iscritti e 18 sono senza portiere assegnato. Sommando tutte le rose della società, 4 club hanno meno di 11 giocatori in età e 6 non hanno un portiere in età identificabile. Verificare prima le assegnazioni interne e poi le carenze di organico. Il lettore segnala FM 27.2.1 come versione non verificata e avvisi sui dati dei club. La compatibilità con FM Academy Manager resta da provare.

## FM27 · V.0.95.0 · Regole e verifica

**Base precedente V.0.94.0.** Conservare l’XML e l’FMF della stessa versione. La [prova 2026–2031 della 0.94.0](TEST-2026-2031.md) documenta 180 corrispondenze tra Champions e Youth League su 180. La 0.94.0 comprende 4.495 affiliate U20, il selettore italiano per società madre anche in presenza di una U23, le giovanili interne in Azerbaigian, Albania, Armenia, Isole Fær Øer e Georgia e la correzione del Pyunik. Al Pyunik la U20 interna sostituisce la terza squadra.

### Campionati Under 18

Nella V.0.95.0 i due campionati e i sette gironi che in origine rappresentavano gli Allievi U17 diventano Under 18. La versione distribuita usa nove nuovi ID e conserva gli originali per lo storico. La formula si ispira ai [gironi federali U17 A e B](<https://files.figc.it/version/c%3AMjY3ZGQ2YTAtYTVkNi00%3ANTJjY2I4YmQtNzI0Yi00/c.u.012%20All.%202%20-%20Under%2017%20Serie%20A%20e%20B%20regolamento%202026-27.pdf>) e alla [Serie C U17](https://www.figc.it/it/giovani/competizioni/under-17-serie-c). La categoria U18 è la scelta di questa mod. Restano le età delle affiliate U18, il percorso U18 → U20 e il Viareggio con le U18 italiane.

| Campionato | File, livello e ID | Gironi | Finali previste |
| --- | --- | --- | --- |
| Under 18 Serie A e B | `ita_u18_0`, 6, `2000590558` | A–C, `2000590561`–`2000590559`. Da 36 a 40 società, da 12 a 14 per girone | Prime quattro di ogni girone e due migliori quinte. Le prime due di ciascun girone entrano ai quarti. 14 partecipanti, 17 partite |
| Under 18 Serie C | `ita_u18_1`, 7, `2000590557` | A–D, `2000590556`–`2000590553`. Da 54 a 61 società, da 13 a 16 per girone | Quattro ammesse per girone. 16 partecipanti, 27 partite |

La classifica senior determina l’organico della stagione successiva. Con due U23 promosse in B, l’obiettivo è avere 38 U18 in A/B. Non completare il tabellone a 40 con prime squadre. Il precedente test a quota fissa aveva inserito Olbia e Taranto nel 2028/29 e le aveva portate anche al Viareggio. Usare `real_life_number_group_teams` come riferimento, limiti variabili, `larger_groups_at_end` per A/B e `north_to_south` per C.

Per ciascuna madre verificare la divisione tramite `get_best_division_teams` sul club specifico, con le divisioni `32` e `33` per A/B o `43127171` per C. Il primo passaggio di `get_teams_from_pool` con `ignore_teams` esclude le affiliate delle madri assenti. Il gruppo finale contiene solo riferimenti a U18. Escludere le seconde squadre di Atalanta, Inter, Juventus e Milan dalla creazione delle affiliate. Contare un’unica U18 per madre anche quando il club ha una seconda squadra nella piramide senior.

### Piramide, età e San Marino

Le 40 U18 già presenti conservano gli ID. Si aggiungono 4.456 affiliate con `Cmag=18`, `Cafl` di tipo 7 e reputazione calcolata in genere sull’85% del riferimento U20. Per le 58 sostituzioni iniziali in C rimuovere soltanto la riserva interna di tipo 12 corrispondente al vecchio record di divisione e stadio. I club inferiori hanno già l’affiliata pronta per una futura promozione. La copertura arriva alla Terza Categoria e non rende giocabili i campionati senior sotto la D.

La data di controllo è il 1º gennaio con `base_year_offset=2` per entrambi i tornei. Nel 2026/27 verificare le distinte rispetto ai nati dal 2009, a prescindere dall’età mostrata il giorno della gara. Tenere separati giocatori in rosa, presenze e posti identificabili nelle distinte.

- **AC San Marino Calcio** (`2000113410`) segue la piramide italiana. Ha la propria U20 e la propria U18.
- **San Marino Academy** (`60021565`) partecipa alla fase a gironi di C con la sua U18. Conserva la nazionalità sammarinese e compete in Italia. L’eccezione riguarda solo questa affiliata. In base al [regolamento FIGC 2025/26, pagina 2](<https://files.figc.it/version/c%3AMjg4ODZkMGItYjY1Zi00%3AYzc2YzgzYTEtN2FiNy00/cu012-all1-under-17-serie-c-regolamento-2025-26.pdf#page=2>), l’Academy fa classifica ed è esclusa dalle finali. Se è nelle prime quattro, subentra la quinta dello stesso girone. Il riferimento è l’edizione 2025/26.

### Ripetere la verifica

1. Ripartire dall’export della versione corretta. In `ita_comps` registrare entrambi i tornei anche in `division_levels` e aggiornare `required_teams`. Conservare separatamente i due tabelloni finali e la Supercoppa Allievi disattivata.
2. Nell’Editor importare l’XML, salvare con nome, eseguire **Regole → Verifica le regole → Tutte**, attendere **8/8** e salvare di nuovo l’FMF. Ripetere dopo ogni modifica. Una verifica singola riguarda solo il livello selezionato.
3. Avviare una nuova partita con un solo FMF e l’Italia giocabile fino al livello Under 18 Serie C. Controllare anche i file esterni di rinomina se a video ricompare U17. Per il plugin facoltativo salvare in locale, uscire dal gioco, preparare la copia e al riavvio caricare direttamente quella.
4. Ad ogni rinnovo dei gironi confrontare gli ID delle società madri con le partecipanti effettive, poi le classifiche con le qualificate. Controllare la prima stagione dopo una promozione U23 dalla C alla B. In mancanza di promozioni prolungare il test. Il solo numero di iscritte non dimostra l’identità delle squadre.
5. Confrontare anche le otto italiane al Viareggio, i 36 abbinamenti europei, le coppe, le rose e le gerarchie giovanili. Quando si leggono i salvataggi distinguere gli ID XML del Viareggio e della Youth League (`2000590545`, `2000590546`) dai riferimenti rilevati in questa carriera (`51406560`, `736086135`). Ricavarli di nuovo ad ogni porting.

### Nomi e compatibilità con le rinomine esterne

La prova D conserva gli ID originali. Nel database locale 2700 il file `No Fake - Competizioni.lnc` assegna a entrambi i campionati e a ciascun girone il nome lungo e il nome breve U17. Il menu della nuova carriera mostrava Under 18, ma l’anteprima del salvataggio riportava ancora U17 Serie C. Non modificare per questo i file esterni dell’utente.

La versione distribuita (prova E) usa **Database → Competizioni → Duplica** sui nove record. Esportare dall’Editor gli ID generati e il valore completo del campo `large`. I nuovi ID valgono per questa esportazione. Per controllare una carriera usare gli identificativi effettivamente letti nel salvataggio.

| Torneo | ID originali | ID duplicati nell’Editor |
| --- | --- | --- |
| A e B | `43344143` | `2000590558` |
| Gironi A, B, C di A e B | `43344150`, `43344151`, `43344152` | `2000590561`, `2000590560`, `2000590559` |
| Serie C | `43344153` | `2000590557` |
| Gironi A, B, C, D di C | `43344154`, `43344155`, `43344156`, `43344157` | `2000590556`, `2000590555`, `2000590554`, `2000590553` |

1. Conservare le 52 rettifiche dello storico prima delle nove operazioni `COPY`. Assegnare alle copie i 18 nomi lunghi e brevi. Collegare i sette gironi ai due nuovi tornei con `cpcm` (Competizione principale).
2. Spostare i 50 riferimenti alle competizioni nelle regole, incluso il Viareggio, e le 98 assegnazioni di divisione `Cdvi` delle affiliate iniziali. Le 99 operazioni sulle vecchie riserve `CSrs` devono individuare il valore precedente `olvl` con il riferimento di origine.
3. Impostare `cext=true` (Non più esistente) sui nove originali dopo la copia. Lasciare intatto lo storico. Nella nuova carriera controllare competizioni attive, calendari e risultati della ricerca separatamente.
4. Nell’Editor, **Regole avanzate → Supercoppa Allievi → Generale → Inattivo** è attivo. Nella scheda del database la colonna “Non più esistente” può ancora indicare “No”. Verificare anche la mancanza di fasi e di partite nel salvataggio. Coppa e Supercoppa Primavera restano attive. Il [campionato nazionale FIGC U18](https://www.figc.it/it/giovani/competizioni/under-18-professionisti) ha una struttura distinta. La mod riprende la divisione A/B e C del torneo U17 e non aggiunge una Supercoppa o una Coppa Italia U18.

### Verifica della versione distribuita

L’XML contiene 134.471 modifiche e 51 elementi di regole avanzate. Prima della distribuzione è stata aggiornata la descrizione della copia di prova senza cambiare le regole. Ripetere sempre la verifica completa dopo una nuova importazione. I risultati della carriera sono nel [rapporto sulle dieci stagioni](COLLAUDO-095-2026-2036.md).

Youth Intake Live 0.16.1 è facoltativo. Il controllo dei contratti legge i tre gironi U18 A/B dagli incontri e confronta l’insieme delle società madri con le prime squadre di A e B. Con 0–4 seconde squadre in B la verifica comprende 40–36 U18 e 354–350 squadre totali. Le U18 di Serie C sono controllate nel rapporto sulle competizioni, ma restano escluse dalla revisione dei contratti. Per un porting verificare nuovamente tutti gli ID nel salvataggio e percorrere almeno un cambio di stagione con una U23 in B.

---

## Archivio tecnico fino a Fix91

**Base storica Fix91.** Usare l’XML canonico del repository. Youth League e Viareggio giocabili usano nuovi record di competizione; la Youth League originale non ha fasi nelle regole avanzate. Secondo il test riferito dall’autore, le registrazioni del Campionato Nazionale Allievi, della Youth League e del Viareggio funzionano dopo salvataggio e caricamento. Restano incluse le correzioni Fix84 delle 23 affiliazioni Under 20, quelle Fix86 delle affiliazioni Under 23 e la storia giovanile corretta in Fix87. Fix88 disattiva la Supercoppa Allievi e iscrive direttamente Juventus Under 20 e Milan Under 20 alla Premier Division International Cup U21. Fix89 ripristina le reputazioni delle Under 20 e Under 18. Fix90 aggrega le regole spagnole e corregge il selettore estero del Viareggio. Le sezioni sui Fix precedenti sono storiche e non sovrascrivono lo stato corrente.

**Fix91 (20 dicembre 2026):** il Viareggio sceglie otto club del Campionato Allievi in ordine di reputazione decrescente al posto delle otto squadre fisse. Quaranta Under 18 italiane hanno reputazioni differenziate da 1040 a 1500, inferiori alle Under 20 corrispondenti dove abbinate. L'XML esportato e l'FMF salvato dall'autore contengono 41 file di regole e 9.090 modifiche database. L'export sposta anche la data iniziale della Champions League al 9 settembre 2026, ore 00:00. SHA-256 XML: `2ec99d3c946f2496f6ef374a998d2a166401c193447ff0760b94ef06279d5c4a`; FMF: `b4ff71df1a9533fa590542940f12263b07bf0e4596f83b2d2f50e69dab1d1c0a`. La selezione dinamica richiede un test in una nuova carriera.

**Fix90 (19 dicembre 2026):** l'XML contiene 27 record di regole italiane e 14 spagnole. Le regole spagnole usano le Under 19. Il Viareggio non richiede più Under 18 spagnole, che nel test precedente provocavano la creazione di una Under 18 fittizia; i tre selettori esteri rimasti usano la giovanile disponibile più simile. L'autore riferisce che nel gioco i club spagnoli partecipano correttamente con le Under 19. L'Editor ha verificato **7/7 campionati italiani** e l'FMF è stato salvato dopo l'ultimo export XML; con l'Italia come gruppo principale non verifica indipendentemente la Spagna. L'XML contiene 41 file di regole e 9.050 modifiche database. SHA-256 XML: `b3942b77d36fced949a4701ca84874c6e3745a9129af6c3622ecce555b17e561`; FMF: `c95c8444d6440b8f490da372851f472646b21b36e205681daa3f12d9d8a5cfc4`.

**Fix89 (19 dicembre 2026):** rimossi i 74 record di reputazione introdotti nel Fix86 per 37 coppie Under 20/Under 18. Le Under 20 riacquistano il valore precedente; le Under 18 tornano a 1000. Inter Under 20 è 1950 e Inter Under 18 è 1000. L'Editor ha verificato 7/7 campionati e l'FMF è stato salvato dopo la verifica. L'XML contiene 27 file di regole e 9.050 modifiche database. SHA-256 XML: `61f2863a846a0c1b4c741f08a0fec5d7a9d7e7687525a7935235534c375ac43e`; FMF: `497fbed7378341533777daa8d702e1f266daa41f93d964d98170c38830e54117`. Per applicare queste modifiche serve una nuova carriera.

**Fix88 (19 dicembre 2026):** la Supercoppa Allievi non è più giocabile, ma conserva la storia. Nella Premier Division International Cup U21 sono iscritte direttamente le affiliate create Juventus Under 20 (DBID `2000230152`) e Milan Under 20 (DBID `2000240996`), al posto delle iscrizioni inglesi temporanee. L’ultimo export dell’autore contiene 27 file di regole e 9.124 modifiche database. SHA-256 XML: `f1e3e3a6a2ca1789b56d22b5791986d2593684be202f9dbaa2e2fe3bbfe18f93`; FMF: `892cc650b1fa7e76a7598e4c1b6b3cec58a0625d75f05340d4a03088f5cdc20b`. Per applicare queste modifiche serve una nuova carriera.

**Fix87:** l’ultimo export dell’autore corregge la storia delle competizioni giovanili usando gli ID delle Under 20 e Under 18 create. Modifica anche la selezione della Supercoppa Allievi e la data della prima partita della Champions League. L’autore ha verificato 7/7 campionati nell’Editor, salvato l’FMF e riesportato l’XML.

### Stato per chi riprenderà il progetto con FM28 — 18 dicembre 2026

| Tema | Stato e prova disponibile |
|---|---|
| Release FM27 | Fix91 è la base corrente. XML e FMF hanno gli SHA-256 riportati sopra. La nuova Youth League (DBID `2000590546`) ha le fasi `leag`, `chrt` e `cup `; la Youth League originale (DBID `214404`) non ha fasi avanzate. |
| Calendario Youth League | Nel salvataggio 2029/30 risultano sei giornate da 18 partite, sei avversarie distinte per club, tre gare in casa e tre fuori. La classifica coincide con i 108 risultati. Le prime 22 e dieci qualificate dal percorso campioni formano i sedicesimi a 32 senza duplicati. La stagione 2028/29 è arrivata alla finale. |
| Affiliate e rose | Fix84 corregge 23 Under 20 il cui elenco di affiliazioni indicava un club madre errato in Fix82/83. Brescia Under 20 punta a Union Brescia. Fix86 include le affiliazioni Under 23 corrette dall'autore per Juventus, Milan e Atalanta. Nel test in carriera riferito dall'autore, la CPU manda i nuovi giovani alle Under 18 dei club senza Under 23. |
| Campionati Primavera | Primavera 1 e 2 giocabili nella release. Fix80 corregge la finale dei playoff di promozione della Primavera 2; il manuale conserva ID, calendario e regole rosa FM27 da rivalidare in FM28. |
| Coppe giovanili | Coppa e Supercoppa Primavera hanno regole di rosa dedicate. Fix79 corregge la partenza della Coppa Primavera dalla seconda stagione; Fix81 mantiene visibile la lista della Coppa dopo il caricamento, nel test riferito dall’autore. |
| Under 18 e Viareggio | Affiliate Under 18 giocabili nei tre gironi Allievi A/B; il Viareggio giocabile usa il nuovo DBID `2000590545`. Fix90 elimina il selettore delle Under 18 spagnole; nel test in gioco dell'autore le spagnole usano le Under 19 senza Under 18 fittizie. I controlli storici sono nelle sezioni 40–41 e Fix69. |
| Registrazioni dopo ricaricamento | Nel test riferito dall'autore, le registrazioni di Campionato Nazionale Allievi, nuova Youth League e nuovo Viareggio funzionano dopo salvataggio e caricamento. L'Editor ha verificato 7/7 campionati sul file Fix85. |
| Registrazione Youth League | Fix59–62 documentano la lista separata e le correzioni delle finestre e dell’avviso «Non registrato». Gli esiti sono riferiti dall’autore nei test descritti più avanti; rivalidare all’inizio e dopo il cambio stagione. |
| Corrispondenza Champions → Youth League | La prova storica Fix83 del 2029/30 aveva 34 club madre corrispondenti su 36. La nuova competizione Fix86 va confrontata club per club con la Champions in più stagioni. |
| Reputazioni e coppa riserve U21 | Fix89 annulla lo scambio di reputazioni del Fix86 per 37 coppie: Under 20 al precedente valore, Under 18 a 1000. L'Editor verifica 7/7; il comportamento in carriera resta da provare. Fix88 iscrive direttamente Juventus Under 20 e Milan Under 20 alla Premier Division International Cup U21. |
| Porting FM28 e durata | **Da fare.** Nessun ID o comportamento FM28 è stato ancora validato. Non c’è una verifica completa di tutte le competizioni e di tutte le 36 corrispondenze per più stagioni consecutive. |

Priorità FM28: completare la corrispondenza di 36 club Champions → 36 affiliate giovanili, una per club. Il traguardo intermedio dei 32 club non italiani è stato raggiunto nel salvataggio 2029/30; le quattro italiane sono selezionate separatamente e due non corrispondono. I test storici su XML alternativi di dicembre 2026 avevano prodotto conteggi diversi, tra cui 27/36 e prime squadre nella Youth League: non descrivono la Fix83. Per modificare la selezione italiana, confrontare sempre i 36 club sorgente e le 36 giovanili nello stesso anno.

Nell’Editor FM27 è stata osservata la fase campionato Champions `leag` con indice **2**. Per un nuovo test esportare l’XML dall’Editor, confrontare un solo selettore alla volta con Fix83 e registrare data di selezione, elenco dei club Champions, tipo di squadra restituito e risultati in una carriera nuova. Provare separatamente il filtro di nazione e la conversione prima squadra → affiliata.

La Crimea è stata una **diagnosi separata**: l’Editor ha segnalato un blocco su club/qualificazioni della Crimea; sono stati provati campi nazione, residenza e qualificazione alle coppe su club crimeani, e il campo di qualificazione vuoto non è rimasto tale in un export. Non c’è una correzione isolata e verificata che risolva la corrispondenza Champions → Youth League. Non trasportare nel porting FM28 modifiche sperimentali alla Crimea o ai 105 club filtrati per nazione senza nuovo export e test mirato.

## 0. Obiettivo del progetto (invariante tra versioni)

Rendere giocabili / coerenti in Italia:

1. Campionato Primavera 1 e 2 giocabili (U20 affiliate, Primavera 1: 20 squadre + playoff; Primavera 2: 32 squadre in 2 gironi)
2. Torneo di Viareggio (invito U18)
3. UEFA Youth League con le Under 20 / affiliate, **percorso campioni incluso** (stage `chrt` nella stessa competizione)

4. Under 23 giocabili nella piramide senior, con registrazione funzionante in Serie C e B.
5. Coppa Primavera e Supercoppa Primavera con trofei riconosciuti e partecipanti U20 corretti.
6. Registrazione Primavera 1/2 con esenzione U18; registrazione separata Youth League (Fix59). Torneo Amichevole Estivo Primavera annuale per la sola Primavera 1 (6 gare nel Fix59). Lista dedicata del torneo introdotta nel Fix60, approvato dall’autore come versione di rilascio. Viareggio U18 senza nuova registrazione.

Preservare piramide A–D, affiliazioni, statistiche individuali, nomi reali (no fake) e helper vanilla non usati.

---

## 1. Cosa cambia a ogni FM (28, 29, …) e cosa no

### Si riporta quasi uguale (pattern)

- Struttura radice: `rule_group` → `files` (nation + comp) → `db_changes`
- Formule `large` (simmetrico vs club+team)
- FourCC / property unsigned (name, COPY, cpsd, …)
- Pattern selettori squadre (`get_specific_team`, `get_best_division_teams`, …)
- Pattern date template anno 2000/2001
- Ricetta **nuova competizione = COPY + rename + regole + lista nation.competitions** (solo se serve un oggetto DB nuovo)
- YL unificata: `leag` + `chrt` + `cup` su `214404`, con **qualificazione interna** (`number_places` / `fate_actions` → stesso competition)

### Si rivalida obbligatoriamente sull’editor della nuova versione

| Cosa | Perché |
|---|---|
| DBID / unique / large di ogni competizione e squadra | SI riassegna o cambia packing |
| Path file release + cartella `editor data` | Nome gioco cambia (`Football Manager 28`, …) |
| `orvs` / `svvs` / `version` / `rule_group_version` / `EdBr` | Build editor |
| Nomi fasi `stgn` (149/150/151, 17/18/20, …) | Possono spostarsi |
| Indici `fixture_rules_index` | Lista rosa locale |
| Formula posti YL per nazione (EN/ES/DE/IT/…) | Può cambiare ogni stagione |
| Helper vanilla (`eur_u19_champs_league`, `u19_cup`) | Non riaccenderli “per prova” |

**Porting FM28/29 — checklist**

1. Esportare le regole nazione Italia dalla nuova build (o aprire il file di questo progetto e far rileggere gli ID).
2. Per ogni riga della tabella competizioni qui sotto: aprire l’oggetto in editor e annotare DBID + unique/large nuovi.
3. Rieseguire la ricetta COPY se una competizione custom non esiste ancora nella nuova DB.
4. Non copiare alla cieca i large FM27: se `high != low`, non è `(DBID<<32)|DBID`.
5. Test: Verifica regole + carriera **nuova** con il `.fmf` salvato dall’editor.

---

## 2. File che conta (FM27)

| Ruolo | Percorso |
|---|---|
| **Release sorgente nel repository** | `FM27 – Italian Youth Revolution  Playable U23, U20 & U18 League.xml` |
| Copia editor data | `Documents\Sports Interactive\Football Manager 27\editor data\` (stesso nome `.xml` + `.fmf`) |
| Questo manuale | `MANUALE_XML_PER_CHATGPT.md` (stesso repo) |

Regole operative:

- Il gioco legge il **`.fmf`**, non l’XML. Serve salvataggio editor + **carriera nuova**.
- Editor già aperto che “Salva” può riscrivere l’XML con una versione vecchia → chiudere senza salvare, riaprire l’XML aggiornato, salvare, carriera nuova.
- Codifica: **UTF-8 senza BOM**, fine riga **CRLF**, indentazione **tab**. Primo byte = `<` (60).
- Dopo ogni scrittura XML: parse (`[xml]` / `XmlDocument.Load`). Se non carica, non chiedere di provarlo in gioco.
- Non scrivere `verf` a mano. “Verificato” lo mette solo l’editor dopo un test regole pulito.
- Non inventare DBID. Non toccare file collaterali (`Original.xml`, dump test, export nazione Italia “sporchi”) salvo richiesta esplicita.
- Export editor di prova: **tenere solo** ciò che serve. **Ignorare** modifiche nazione Italia / tipo trofeo / junk non chiesti.
- File di prova tipo `FM27_Youth_League_test_qualificazione_interna.xml`: se diventa la release, **solo rinominare** al nome canonico sopra — stessi byte, zero riscritture.

---

## 3. Anatomia del record

```
<record>                    <!-- radice -->
  <record id="rule_group">  <!-- busta nazione / gruppo -->
    ...
    <list id="required_teams">...</list>
    <list id="fixture_rules">...</list>
  </record>
  <list id="files">
    <record> file_type=nation ... <list id="competitions">...</list> </record>
    <record> file_type=comp  ... fasi, date, selettori </record>
    ...
  </list>
  <list id="db_changes">...</list>
</record>
```

- Un `files/comp` con un certo competition ID **sostituisce** tutte le regole base di quella competizione.
- Non aggiungere stub di competizioni che non sono nel file.
- FM27 busta nota: `SubF` `./europe/ita/men/` (+ leagues/u20); `EdBr` radice `fm27-rel-04-update1`; `orvs`/`svvs` 2700; version 3756; `rule_group_version` 1687. Rivalidare su FM futuri.

---

## 4. Due formule `large`

**Simmetrica** (nazioni, molte competizioni “semplici”):

`large = DBID * 4294967297` (= `(DBID << 32) | DBID`)

**Asimmetrica** (club + team, e alcune competizioni): high e low diversi; leggere dall’editor, non inventare.

Puntatore competizione tipico:

```xml
<record id="competition">
  <unsigned id="id" value="1668246896"/>
  <large id="competition" value="UNIQUE"/>
  <integer id="DBID" value="DBID"/>
</record>
```

Non inventare il DBID: prendere low 32 della unique mostrata dall’editor, o il DBID che l’editor mostra sull’oggetto.

---

## 5. Ricetta: creare una nuova competizione (COPY)

Senza questo, l’editor mostra: **NESSUN RECORD TROVATO PER &lt;DBID&gt;** — le regole esistono ma l’oggetto DB no.

### Passi (editor o XML)

1. **Duplicare** una competizione esistente nell’editor.
2. In `db_changes` deve comparire la proprietà **COPY**:

```xml
<record>
  <integer id="database_table_type" value="25"/>
  <large id="db_unique_id" value="SOURCE_UNIQUE"/>
  <unsigned id="property" value="1129271385"/>       <!-- fourCC COPY -->
  <record id="new_value">
    <integer id="database_table_type" value="25"/>
    <integer id="dcty" value="0"/>
    <large id="db_unique_id" value="NEW_UNIQUE"/>
  </record>
  ...
</record>
```

3. **Rename** sul `NEW_UNIQUE` (cnam / csnm / c3ln).
4. **Regole** `files/comp` con competition = large+DBID del nuovo oggetto; `type` cup/division; `file` stringa univoca.
5. Registrare in **`nation` → `list id="competitions"`** (stesso form large+DBID).
6. Se serve: riga in `fixture_rules` (competition = DBID intero).
7. **Non** lasciare valori duplicati della sorgente sulla copia: riscrivere solo ciò che serve.

**Nota storica FM27:** lo split Domestic (`uyl_domestic` / DBID `2000590564`) è **rimosso** dal file release. Il percorso campioni attivo è solo lo stage `chrt` dentro `youth_league`. Non ricreare Domestic né rifare lo split cross-comp.

Sintomo se manca COPY o DB sbagliato: banner viola *NESSUN RECORD TROVATO PER &lt;DBID&gt;* sul campo Competizione.

---

## 6. Proprietà `db_changes` (fourCC → unsigned)

| unsigned | fourCC / ruolo |
|---|---|
| 1129271385 | **COPY** — crea oggetto duplicato |
| 1668178285 | cnam nome lungo |
| 1668509293 | csnm nome corto |
| 1664314478 | c3ln tre lettere |
| 1668313956 | cpsd giocabile |
| 1668441972 | crgt squadre registrate |
| 1668183145 | Nnat nazione |
| 1954115685 | type affiliazione |
| 1634100844 | club padre affiliazione |
| 1129542259 | lista squadre riserve |
| 1130456684 | lista affiliazioni |
| 1818588780 | livello (5 = livello 5, non “Squadra C”) |
| 1130657385 | divisione |
| 1415870057 | Tdvi divisione riserve |
| 1668246896 | puntatore record competizione |
| 1851880553 | puntatore nazione |
| 1131307373 / 1131638381 | nome / corto club |
| 1413705326 | soprannome |

`lsop`: 0 azzera, 1 aggiorna olvl che combacia, 2 aggiunge, 3 toglie. `cpsd` in `olvl` è snapshot; `cpsd` in `new_value` è ciò che si scrive.

---

## 7. Puntatore squadra (`get_specific_team`)

Affiliata stessa, **senza** `reserve_type` e **senza** `ignore_teams`:

```xml
<record>
  <string id="id" value="get_specific_team"/>
  <record id="team">
    <unsigned id="id" value="1952801133"/>
    <large id="Ttea" value="TEAM_LARGE"/>
    <integer id="DBID" value="TEAM_DBID"/>
  </record>
</record>
```

`1952801133` = fourCC record squadra. Variante con `ignore_teams` + `reserve_type_1` 18 = Under 20 di gioco della prima squadra → **non** usarla sulle 20 affiliate.

---

## 8. Affiliazioni e riserve

Menu affiliazione: **non esiste** tipo “Under 20”; tipo 18 su affiliazione è invalido. Nel test scambio ID, l'Editor mostra il valore 5 come “Squadra C” e 7 come “Società 3”. Selezionando “Seconda squadra” e riesportando, il nuovo valore è 8. L'Under 23 dell'Inter resta “Squadra B”.

- `reserve_type` **18** = modello Under 20  
- `reserve_type` **12** = modello Under 18 (`ita_u18_0` / 43344143)

Inter: nel test di scambio ID l'Under 20 risulta **Squadra C**; la precedente deduzione “Seconda squadra = 5” era errata. L'esperimento successivo cambia soltanto i nomi e le competizioni delle Under 18/20, lasciando intatte affiliazioni e reputazione per ogni ID. Le modifiche di affiliazione in `property=1130456684` includono liste complete e record successivi: `olvl/Cclu` identifica il vecchio collegamento da modificare. Affiliate: `cpsd` true fuori da `olvl`.

Nazione: `reserve_teams` = `create_u20s, create_u18s`; `u20_team_type` = `first_youth_team_disabled`. `league_comps` vuoto → Under 20 di gioco restano su Primavera 2 (`43344139`). Non puntare `league_comps` su `43344138` (entrerebbero tutte).

**Iscrizioni ai tornei riserve e squadre fittizie (prova del 18 dicembre 2026).** L'autore ha osservato che l'iscrizione della Juventus alla Premier Division International Cup U21 faceva comparire una Juventus Under 21 fittizia: il gioco creava la squadra giovanile mancante per far partecipare il club al torneo riserve. Per questa configurazione, controllare le iscrizioni esplicite prima di attribuire la comparsa di una nuova Under 21 alle affiliazioni. Nel file di prova della coppa, le due iscrizioni di Zebre/Juventus sono state sostituite con Arsenal e quella del Milan con Liverpool, club inglesi di massima divisione; verificare sempre in una nuova carriera quali squadre il gioco crea e iscrive. È un comportamento osservato in questo test, non una garanzia per ogni competizione riserve o versione di FM.

---

## 9. Tabella competizioni (FM27 — rivalidare ID su FM futuri)

| Cosa | DBID | Unique / large | File | Note |
|---|---|---|---|---|
| Campionato Primavera giocato | 43344138 | 186161655226654986 | ita_u20_0 | division, liv. 4, fixture_rules_index 27 (Fix 33) |
| Primavera 2 (gioco) | 43344139 | 186161659521622283 | ita_u20_1 | **attiva**; livello 5, indice 27 (Fix 33), 32 squadre / 2 gironi |
| Torneo Amichevole Estivo Primavera | non assegnato come intero nel record comp | 390027300705310416 (riferimenti comp Fix59; db_changes 390027300027300027) | ita_u20_summer_friendly | friendly_comp, indice 27 nel Fix59; 20 squadre, 6 gare. Lista interna dedicata nel Fix60 approvato |
| Campionato U18 (partite) | 43344143 | (simmetrico) | ita_u18_0 | u18_division, idx 4, reserve 12; in gioco “U17” |
| Youth League | 214404 | 920858168345988 (riferimento storico; record comp Fix59 usa DBID intero) | youth_league | club_champions_cup nel Fix59; `leag`+`chrt`+`cup`; regole interne custom_competition, senza indice esterno né setup_date |
| Torneo di Viareggio | 43131832 | 185249807899698104 | coppa_internazionale | cup; fixture_rules_index 24 |
| Coppa Primavera | 43344160 | 186161749715935520 | ita_u20_cup | cup, indice 8, finale unica neutra ai rigori |
| Supercoppa U20 | 43344161 | | ita_u20_super_cup | cup, indice 26 |
| Coppa Italia | 1301412 | | ita_cup | |
| Coppa Italia Serie C | 1301413 | | ita_c_cup | |
| Coppa Serie D | 43163373 | 185385275463212781 | | non riscrivere |

Attenzione: `ita_c_cup` è condiviso da Coppa C e Coppa D nel Fix 22: distinguerle con ID competizione, non solo nome file.

Ancore sicure per script: tag `youth_league`, `coppa_internazionale`, stage id `chrt`. **Mai** il primo `IndexOf` di `43131832` nel file (rompe l’XML).

Oggetti da non confondere: shell u20 / rename sbagliati con stesso low DBID e high diversi — sono oggetti diversi.

---

## 10. Youth League — architettura storica Fix59 (non usare i conteggi come stato Fix83)

I 26 posti del percorso lega descritti qui sotto appartengono alla configurazione storica. **Fix83 ha 36 squadre in `leag`**. La corrispondenza è 34/36 nel salvataggio 2029/30; le due differenze sono italiane.

### Architettura (una sola competizione)

`214404` / file `youth_league`, tre stage:

| Stage id | Index | Ruolo |
|---|---|---|
| `leag` | 0 | Percorso lega, 26 squadre |
| `chrt` | 1 | Percorso campioni (nome storico del progetto) |
| `cup ` | 2 | Knockout da sedicesimi |

**Non** spostare i 10 campioni in una competizione esterna. Il passaggio agli R32 è **qualificazione interna**.

### Percorso lega (`leag`)

- 26 squadre, fase campionato.
- Italia: `get_best_division_teams` su Primavera `43344138`, **senza** `desc_reputation`, max overall **4**, `team_pool` = 20 `get_specific_team` (prime 4). Stesso pool in lista competizione (max 4).
- Il Fix59 usa `club_champions_cup`; mantenere i selettori originali della base funzionante.
- Calendario: 6 MD mercoledì, `extra_league_games` 6/6.
- Dato storico: indice 23, dipendenze UCL. Nel Fix59 l’indice 23 nazionale non è più assegnato alla Youth League; usa le regole interne (sezione 31). Le dipendenze forzate dalla fase 2 UCL sono state rimosse; preservare il record funzionante.
- Qualificazione: `number_places` **22** → `next_stage` R32 (`2000547676`), `stage` **2**.
- **Non** registrare affiliate in Squadre registrate.
- **Non** riaccendere `eur_u19_champs_league` / `u19_cup`.

### Percorso campioni (`chrt`)

- Stage id **`chrt`** (nome corretto da usare sempre).
- Cup a 3 turni: stgn **149 / 150 / 151** (nome = calendario). Terzo turno: **151**, non 143.
- Date template: settembre–novembre 2000 (giorno/mese sul record; rivalidare se SI sposta).
- Pool: stessi selettori storici del percorso campioni; esclude le squadre già in `leag` (`get_league_stage_teams` + `ignore_teams` su YL stage 0).
- `dont_add` **false** sulla fase.
- Fate vincitori 3° turno: `fate_actions` / `qualification`, `team` winner, **`stage` 2**, `stage_name` 151, `next_stage_main_stage_name` R32 `2000547676`.

### Sedicesimi (`cup `, index 2)

32 squadre, **solo** pull interno:

- `get_qualified_teams` stage **0**, `next_stage` R32, seeding 0, max **22**
- `get_qualified_teams` stage **1**, `next_stage` R32, seeding 22, max **10**

Requisiti: stage 0 e stage 1. `dont_add` **false**. `minimum`/`maximum` 32.

Poi ottavi 16 → quarti 8 → semi/finale `host`.

### Fatto confermato: qualificazione interna

Cross-comp (Domestic → YL) **non** riempie gli R32 in carriera come previsto. La soluzione verificata è:

- stessa competizione
- `number_places` / `fate_actions` verso lo stage knockout
- `get_qualified_teams` sugli stage precedenti

Verifica editor “mancanti 32” con fasi ancora aperte è attesa; il test reale è carriera nuova + `.fmf` aggiornato.

### `dont_add` — fatto confermato (Matt7046)

**`dont_add_stage_if_not_enough_teams` = true → la fase NON viene creata.** Non è un trucco Verifica: in carriera la fase manca. Su `chrt` e sugli R32 YL deve restare **false**.

Verifica “mancanti 32”: `get_qualified_*` vale 0 e `add_null_team` non conta. Non riempire i sedicesimi con Primavera o riserve.

### Domestic

**Eliminata** dal release (fixture_rules, nation.competitions, files/comp, COPY/rename). Non ricrearla.

### Posti nazione (conteggio 2026/27 di riferimento)

Inghilterra 5, Spagna 5, Germania 4, Italia 4, Francia 3, Olanda 2, Portogallo 2, Belgio 1 (+ EPS). Migliori per reputazione, non club nominati. `next_lower_team` non deve salire alle B. `ignore_teams_in_unfinished_division` false obbligatorio per i big EN. Miscuglio U18/U19/U20 voluto.

Ripiego riserve (massimi) — usato per chiudere buchi Verifica, non è regolamento ufficiale UEFA:

- Max 2: TR 799, CZ 763, SCO 793, AT 755, SUI 798, GRE 772, NOR 786, DEN 764, CRO 781, SRB 802, UKR 800  
- Max 1: POL 787, ISR 775, SWE 797, ROU 790, BUL 760, SVK 794, HUN 773, SVN 795, FIN 768, IRL **789** (non NIR 785; SVK 794 non “575”)

---

## 11. Viareggio — stato attuale

- `comp_inactive` false; `date_range` ago–ott offset 0; setup lun 24 ago 2000. **Non** setup feb/mar/lug.
- Fase 0 `grou`: 4 gironi, `use_reputation`, min 3 max 4 / girone; competizione min 12 max 16; `top_playoff` 2 → quarti.
- Italia: `get_best_division_teams` su `43344143`, reserve 12, max 8.  
  Estere: `get_best_reserve_teams` tipo 12, `ignore_unfinished` **true**, max 2: EN/ES/DE/FR.  
  `ignore_unfinished` false sulle estere → crash sorteggio.
- Knockout: quarti/semi/finale stgn 17/18/20; `dont_add` true; `add_history_if_not_enough` false.
- Indice rosa 24. Non riusare id figli U18 43344150–52. Non forzare le 20 Primavera.

---

## 12. Primavera 20 + playoff

| club | team DBID | team large |
|---|---|---|
| Juventus affiliata | 2000778245 | 1895563163592651781 |
| Como | 2000778247 | 1291021335287395335 |
| Roma | 2000778254 | 2424432920887391246 |
| Lazio | 2000778255 | 1488306796853556239 |
| Fiorentina | 2000778259 | 888494517815178259 |
| Atalanta | 2000778269 | 780708568310576157 |
| Inter | 2000778270 | 1918609584440833054 |
| Milan | 2000778271 | 217882971372352543 |

(+ altre fino a 20 — stessa sequenza `20007782xx` nel file; buchi esclusi: Pescara/SPAL/Frosinone/Novara/Palermo/Spezia/Brescia spostati via `db_random_id`).

Campionato: 20 squadre, A/R, 38 date, dom 22/8/2000–8/5/2001, ore 20:45 (Fix 22). Fase `leag` 0: `top_team_are_champions` false. Playoff `plyf` 1: top 4; scudetto solo finale stgn **20** (semifinali 18). Non fondere date playoff nelle 38.

La Juventus in lista **non** è la Juventus “vera” (Next Gen / U20 di gioco). Per la vera U20 serve l’unique letto in editor — non inventarlo.

Piramide: 0 A, 1 B, 2 C, 3 D, slot 4 = Primavera `43344138`. Serie D retrocede ancora a Eccellenza `43078059`. Non sigillare alla D. Non spostare livelli.

---

## 13. Nomi fasi (`stgn`, unsigned 1937010285)

| intero | schermo |
|---|---|
| 6 / 7 | 1° / 2° turno |
| 17 / 18 / 20 | Quarti / Semi / Finale |
| 21 | Playoff (nome fase) |
| 28 | Preliminare |
| 149 / 150 / 151 | Turni percorso campioni `chrt` (nome = calendario). Non usare 143 sul terzo |
| 164 / 165 | turni coppa U18 nel file |

Non inventare stringhe nome fase. Per le date playoff usare insieme `stage_name` + `main_stage_name` interi (modello Serie B).

---

## 14. Date template

- Anno **2000** = primo anno solare stagione; **2001** = secondo. Per date nel secondo anno: `date_range` `end_year_offset` 1. Non esiste `start_year_offset` 1 in questo file.
- Il gioco mappa giorno-settimana del template sulla settimana reale.
- Finestra che parte a luglio + setup a feb/mar anno 2001 → competizione annullata il 1/7 (successo al Viareggio).
- `dont_add_stage_if_not_enough_teams` salta la fase; se anche `add_history_record_if_not_enough_teams` true, scrive comunque un campione (Juventus U20 “vinse” Viareggio a 0 partite).

---

## 15. Indice regole rosa (FM27)

0 coppa, 1 A, 2 B, 3 normale, 4 U18, 5 C, 6 C2, 7–10 varianti U20, 11–20 vuoti, 21–22 Serie D, **23 YL storico (non referenziato nel Fix59)**, **24 Viareggio**, 25 regola sperimentale Coppa C, 26 Supercoppa U20, 27 Primavera 1/2 (e torneo estivo nel Fix59). Non inserire in mezzo e non eliminare i record vuoti. Coppa Primavera 8. Youth League Fix59 e torneo estivo Fix60 usano regole interne, non un nuovo indice nazionale. L’indice 7 resta disponibile per gli altri usi storici.

---

## 16. Errori editor (IT) — lettura rapida

| Messaggio | Significato tipico |
|---|---|
| Nessuna squadra trovata per la fase 0 | Cancella tutta la competizione |
| Non ci sono abbastanza squadre… mancanti X | Turno creato ma shortfall X |
| Ha giocato più del massimo partite fase N | Calendario oltre il max fase |
| Giornate fase 0 = 0 ma dovrebbe 38 | Manca `number_dates` |
| è X ma dovrebbe essere Y | X = nostre regole, Y = calcolo editor |
| NESSUN RECORD TROVATO PER &lt;DBID&gt; | Oggetto DB assente (manca COPY / ID sbagliato) |
| Lista in cima con 0 elementi | Lista vuota, non “regola squadre” |

Crash duro il giorno del sorteggio ≠ dialogo Verifica. Ipotesi forte Viareggio: sorteggio riserva estera in campionato non finito → crash; `ignore_unfinished` true mitiga ma può riempire di giovanili vuoti.

`comp errors.txt` con solo “Egyptian League Cup” **non** è il crash del progetto.

---

## 17. Nazioni (DBID → large simmetrico FM27)

Italia 776, Inghilterra 765, Spagna 796, Germania 771, Francia 769, Portogallo 788, Olanda 784, Belgio 757, Serbia 802, Svizzera 798, …  
`large = DBID * 4294967297`.  
`season_update_day` Italia: 30 giugno. Non cambiare a caso.

---

## 18. Cosa non fare (sempre)

- Non inventare DBID / unique / large / città / club.
- Non azzerare retrocessione Serie D né spostare livelli A–D.
- Non fondere file esterni a caso (`No_2024_format_V2`, Worldwide CL, FM26/22 in FM27).
- Non riaccendere helper YL vanilla per “provare”.
- Non ricreare `uyl_domestic` né rifare lo split Domestic → YL cross-comp.
- Non dichiarare risolto un bug senza carriera **nuova** + `.fmf` aggiornato.
- PowerShell: non usare `-shl 32` per large; costruire XML con StringBuilder; normalizzare CRLF dopo here-string.
- Script one-shot: cancellarli dopo l’uso; non rieseguire script vecchi sul file release.
- Se un file di prova GPT/editor è già corretto: **solo rinominare** al nome release, non riscrivere a mano.

---

## 19. Ordine di lavoro consigliato per un’IA

1. Leggere questo manuale + tabella ID della **versione FM target**.
2. Se manca un oggetto DB → ricetta COPY (§5), poi rename, poi regole, poi `competitions`.
3. Modificare solo i blocchi necessari (ancorarsi a `file` string / unique / `chrt`, non al primo IndexOf di un DBID).
4. Parse XML → sync in `editor data` → utente: apri editor, salva `.fmf`, Verifica, carriera nuova.
5. Aggiornare **questo manuale** con ogni fatto nuovo verificato (ID, date, workaround, errori).


---

## 20. Aggiornamento operativo 30/11/2026 — basi e stato dei fix

- **Base storica precedente: Fix 22** (`FM27_Italian_Youth_Revolution_22_Primavera_Domenica.xml`). Non usare Fix 23 come base. Fix 24–28 sono rami falliti; la base a quella data era Fix 33, ora superata dal Fix59.
- Base storica corretta per U23: `FM27_Italian_Youth_Revolution_16_Supercoppa_Eleggibilita(1).xml`; la variante senza `(1)` non va confusa con quella approvata.
- Fix 19: ripristino statistiche; Fix 20: regola maggioranza partite prima squadra; Fix 21: prova limite 5 presenze, non definitiva; Fix 22: blocco 3 giorni e domenica sera; Fix 23: lunedì, scartato; Fix 24: prova Date TV Europa League.
- Verifica effettuata per questo manuale: lettura e parsing dei file Fix 22 e Fix 24, confronto testuale. Fix 24 differisce dal 22 solo per un record TV di 8 righe. I test in gioco sono quelli riferiti dall’autore nella conversazione, non simulazioni eseguite dall’IA.
- Non cambiare le affiliazioni esistenti per risolvere disponibilità o calendari. Non confondere Squadra B, C e `reserve_type`.

## 21. Under 23: iscrizione e disponibilità nelle competizioni senior

Sintomo storico: se si selezionava la rosa U23, la partita risultava bloccata; non selezionandola si potevano utilizzare tutti. Non risolvere eliminando alla cieca l’iscrizione. La soluzione adottata mantiene la registrazione e rimuove restrizioni incompatibili sulle presenze in prima squadra (5 gare, 50 in massima serie) e sulla registrazione senior dai blocchi di campionato interessati.

Configurazione Fix 22 letta in XML:

| Competizione | Indice | Configurazione da preservare |
|---|---:|---|
| Serie A | 1 | `under_22_players_are_always_selected`, rosa 25 |
| Serie B | 2 | `under_23_players_are_always_selected`, rosa numeri max 99, limiti over esistenti |
| Serie C | 5 | `under_20_players_are_always_selected`, rosa 25, `domestic_division`, minimo U19 esistente |
| Coppa Italia Serie C (1301413) | 5 | stesso indice della Serie C |
| Serie D / Coppa D (43163373) | 21 | registrazione max 99; non confondere con indice 22 |

L’indice 25 contiene `players_registered_for_first_team_in_match_squad_maximum` = 0, ma **non è assegnato alla Coppa C nel Fix 22**. Non ricollegarlo automaticamente. La prova con U23 e Gubbio in campionato/coppa C è stata riferita come riuscita; non equivale a test di tutti i club. Restano da ripetere promozione in B, Milan Futuro/Alessandria in D e Coppa D, Supercoppa C.

## 22. Coppa Primavera — trofeo e finale

File `ita_u20_cup`, DBID 43344160, indice 8. Il trofeo non compariva nei trofei vinti quando la competizione era impostata come coppa giovanile con priorità amichevole. Correzione confermata dall’autore: `type=cup` (non `u20_cup`), `shared_round_data/priority=national_cup_low` (non `friendly`). Non cambiare altre proprietà DB per questo sintomo senza prova.

Finale stgn 20: 2 squadre, 1 partita, `number_legs=1`, nel record `date` impostare `stadium_rules=neutral` e `match_rules=pen` (rigori dopo 90 minuti, niente supplementari). Nel Fix 22: mercoledì 11 aprile template 2001 ore 15:00. Preservare sorteggio e turni precedenti.

## 23. Supercoppa Primavera — primo anno, vincitori e rosa

File `ita_u20_super_cup`, DBID 43344161. Prima stagione 2026/27 il gioco sceglieva Atalanta e Fiorentina senior; la seconda stagione sceglieva correttamente le giovanili (Genoa/Bologna nel test). Fix 15/16: `get_registered_teams` come primo selettore e due record `registered_teams` con `year=2026`:

| Club U20 affiliato | DBID | large |
|---|---:|---:|
| Atalanta | 2000778269 | 780708568310576157 |
| Fiorentina | 2000778259 | 888494517815178259 |

Seguono due `get_last_winner`: competizioni 43344138 e 43344160, `reserve_type_1=18`, `use_higher_team_type=no_fallback`, seeding 0. Per FM28 sostituire anno e vincitori iniziali con quelli corretti del database, non riciclare 2026. `type=cup`, `priority=national_cup_low`, indice dedicato 26, disciplina 4; gara unica, `match_rules=extra_time, pen`, template ven 3 novembre 2000 ore 15:00. Non applicare limite zero registrati senior: aveva reso indisponibili veri U20 (12 conteggiati come senior). La correzione di eleggibilità è stata confermata; trofeo e selezione dinamica su più stagioni vanno ricontrollati.

## 24. Regole giovanili e statistiche — configurazione effettiva Fix 22

Dentro `files/nation/list[@id="fixture_rules"]`, indici 7, 8, 23, 26: `use_squad_numbers=false`, `over_20_players_in_match_squad`, `compare_type=less_than`, `value=0` (convenzione del file: zero fuoriquota). Questa è la configurazione storica: dal Fix 29 l’iscrizione obbligatoria è introdotta con un indice separato 27, senza alterare questi quattro blocchi. Tutti e quattro hanno la regola maggioranza:

```xml
<list id="squad_selection_eligibility_new">
    <string value="player_ineligible_for_b_team_if_played_majority_of_games_for_first_team"/>
    <string value="player_ineligible_for_first_team_or_reserve_youth_within_three_days"/>
</list>
```

Il blocco sopra è **solo per indice 7** (Primavera 1/2). Per 8, 23, 26 conservare soltanto la prima stringa. Il nome della prima regola riguarda la Squadra B, non garantisce che operi sulle affiliate di tipo C. Non interpretarla come limite carriera o come 50% delle presenze del giocatore senza test. Percorso editor: Mostra le regole → Italia → Regole 7 → Disponibilità per la selezione della rosa → Restrizioni temporanee. Il comando tre giorni è stato letto da export editor, non inventato.

**Errore da non ripetere:** `players_registered_for_first_team_in_match_squad_maximum=0` nei campionati Primavera faceva sparire le statistiche individuali. Fix 18 (priorità `league_low`) da solo non risolveva; Fix 19, rimozione del limite, ha ripristinato le statistiche. Il limite è assente anche da 8, 23, 26 nel Fix 22. Gli U22 sono automaticamente selezionati in Serie A: la registrazione senior non distingue in modo affidabile un vero Primavera. Il comando `player_ineligible_for_u23_team_if_played_5_games_for_first_team` fu provato nei Fix 17/21, ma non fa parte della configurazione stabile; non è dimostrato che conti l’intera carriera.

## 25. Calendario Primavera — esperimento domenica vs lunedì

Fix 22: `ita_u20_0` e `ita_u20_1`, stage `leag` index 0, `schedule/record`, `start_date` e `end_date` con `day_of_week=sun`; `match_days/record`: `day_of_week=sun`, `time=2045`. Template 22 agosto 2000–8 maggio 2001. Priorità `league_low`. Non cambiare playoff, playout, coppe o Youth League quando si cambia questo calendario. Primavera 1 ha anche stage `pout` index 2; Primavera 2 stage `prom` index 1, due gironi `north_to_south`, 32 squadre. Preservare promozioni/retrocessioni e selettori del file, non appiattirli.

Test riferiti dall’autore:

- Fix 22, 2 dicembre 2026, Alajbegović: 8 presenze Serie A, 1 Primavera, 0 coppa e 0 continentali con U20. Partite Primavera alle 20:45 e statistiche visibili. Carriera iniziata ad agosto inoltrato: confronto con altri test non perfettamente omogeneo.
- Unica gara U20: domenica 8 novembre contro Inter, voto 8,10; prima squadra aveva il posticipo Juventus–Sassuolo lunedì 9 novembre ore 19:00, dopo OFI del giovedì 5. Non è stato accertato se fosse convocato anche il lunedì.
- Fix 23 (lunedì 12:00) scartato: 6 presenze in Primavera; ha giocato in prima squadra il 18 ottobre e in Primavera il 19 ottobre. Il blocco tre giorni non ha impedito questo caso. Ipotesi dell’autore: reset settimanale al lunedì; **non dimostrata**. Non proporre ancora il lunedì come soluzione senza nuove prove.
- Camarda: se trattenuto in panchina senior, il gioco può non farlo scendere in Primavera; comportamento osservato, non necessariamente un errore XML.
- Youth League: sei date fase campionato già mercoledì nel Fix 22. L’esperimento Fix 23 mirava anche a fissare il mercoledì; non riportare automaticamente le modifiche a percorso campioni/knockout, né eliminare righe senza confrontare i sei appuntamenti reali. Il Fix 22 è stato ripristinato integralmente.

## 26. Fix 24 — posticipi Serie A dopo Europa League/Conference League (SCARTATO)

Problema residuo: se la prima squadra gioca lunedì, il giovane può disputare Primavera domenica. Obiettivo: conservare la domenica 20:45, anticipare le gare senior delle squadre europee, mantenere i posticipi delle altre quando possibile.

Percorso editor: Serie A → Fasi → Fase 0 → Calendario del campionato → Date TV → Tipo di gara (non Tipo di TV). Menu mostra `Squadre Europa League (soltanto)`, `Europa League Teams Ignoring Clashes`, `Squadre campionato europeo`. Il primo è stato esportato con enum `uefa_cup_teams_only`. Copertura Conference League non confermata. Date TV speciali riguardano festività: lasciate invariate.

Fix 24 effettivo, inserito dopo la quarta regola TV e prima delle due regole lunedì, nella lista `tv_dates`:

```xml
<record>
    <integer id="number_matches" value="4"/>
    <string id="tv_type" value="satellite"/>
    <string id="matches_type" value="uefa_cup_teams_only"/>
    <string id="day_of_week" value="sun"/>
    <string id="new_day_of_week" value="sun"/>
    <string id="new_time" value="1800"/>
</record>
```

**Anomalia da verificare:** nel Fix 24 effettivo `new_time` è un tag `string`, mentre i record TV vicini usano `integer`. Il parsing XML riesce ma non dimostra che l’editor accetti il tipo. Riesportare dalla UI e verificare; non promuovere questo ramo a release prima del test. La nuova riga aggiunge quattro partite potenziali, non quattro squadre e non una garanzia di esclusione dai posticipi. Verificare che non sottragga partite alle altre fasce o alteri distribuzione TV.

Regole lunedì originali, lasciate invariate: `matches_type=shared`, `number_matches=1`, `new_day_of_week=mon`, `new_time=2030`, `backup_day_of_week=sun`; indici 0–2 (backup 2030) e 3–36 (backup 1500). Se il filtro selettivo non funziona, provare separatamente a cambiare il nuovo giorno delle due regole a domenica (interessa tutti i club), oppure indagare `min_clash_days`/regole recuperi e periodi pausa. Queste alternative sono state poi provate senza successo (vedere §28). Non eliminare posticipi globalmente senza consenso.

Test richiesto: nuova carriera, controllare date di almeno una squadra Europa League e una Conference League, più una senza coppe; confrontare convocazioni U20, recuperi, 38 giornate A, statistiche. Se fallisce, tornare al Fix 22.

## 27. Pubblicazione e checklist FM28

Questa checklist è storica; per la base corrente e il problema aperto della corrispondenza Champions → Youth League vale lo stato FM28 in testa al manuale. Steam FM27: appid `4530370`, publishedfileid `3847441908`; il vecchio `Aggiorna_FM27.vdf` è stato archiviato fuori dal repository il 17 dicembre 2026. Preparare un nuovo VDF solo dopo verifica del nuovo FMF. Non riusare appid/item FM27 per FM28 senza verifica.

Sequenza FM28:

1. Esportare regole vanilla Italia e competizioni europee, conservare backup. Importare il Fix59 (o una release successiva effettivamente approvata) solo se l’editor nuovo lo supporta; altrimenti riprodurre le modifiche per blocchi. Non riusare numeri di build o unique alla cieca.
2. Ricostruire mappa ID di affiliate U20/U23, competizioni, registrazioni e affiliazioni; conservare livelli della piramide. Rilevare da editor le enum e i tipi dei campi modificando una sola voce per export e confrontando il diff.
3. Riprodurre Primavera 1/2, playoff e playout, regole rosa 7/8/23/26/27, Coppa e Supercoppa, Viareggio, YL unificata. Aggiornare vincitori iniziali Supercoppa e posti europei. Replicare registrazione U23 C/B senza riattivare limiti falliti.
4. Preservare domenica 20:45, registrazione 27 e torneo estivo a 8 giornate. Non riportare i Fix 23–28 falliti.
5. Verificare sintassi XML, diff mirato, Verifica regole editor e salvare `.fmf`; nuova carriera da inizio stagione. Testare fino ad almeno due cambi stagione, compreso calendario e qualificazioni YL fino alla finale.
6. Matrice di test: U23 selezionabile e giocabile C/B e relative coppe; club normali Gubbio/Alessandria e Milan Futuro o equivalenti; Primavera 1/2 giocabili con zero fuoriquota e statistiche; Coppa finale unica/trofeo; Supercoppa U20 primo e secondo anno/trofeo; Viareggio sorteggio e finale; **YL fase campionato 36 squadre**, con confronto nominativo tra club Champions e affiliate Youth League, poi 32 → 16 → 8 → finale; torneo estivo annuale e amichevoli autonome residue; confronto presenze senior/giovanili; nessun crash. Registrare date, club, esito e file esatto. Pubblicare solo dopo verifica.

Il manuale è una memoria tecnica da allegare insieme all’XML stabile e all’eventuale ramo sperimentale quando si inizierà FM28: non sostituisce i file sorgente né dimostra compatibilità con la futura versione.


## 28. Fix 24–28 — tentativi scartati e motivo

Tutti i test seguenti sono riferiti dall’autore; non sono verifiche indipendenti del motore FM.

| Fix | Intervento | Esito |
|---|---|---|
| 24 | Date TV, filtro `uefa_cup_teams_only` | Posticipi lunedì ancora presenti |
| 25 | Due regole TV lunedì spostate a domenica | Posticipi lunedì ancora presenti |
| 26 | `day_order_for_moved_fixtures`, giorni preferiti per recuperi | Posticipo Juventus–Lecce 26 ottobre ancora presente |
| 27 | `valid_fixture_dates`, domenica/mercoledì/venerdì/sabato | Lunedì ancora presente |
| 28 | `max_matches_on_day`: `number_matches=0`, `day_of_week=mon` | Non funziona |

Non attribuire con certezza i posticipi a regole hardcoded. Il ramo calendario è stato abbandonato: Fix 29 riparte dalla configurazione precedente stabile, senza cercare di eliminare i lunedì della Serie A.

## 29. Fix 29 — registrazione Primavera: soluzione confermata

Nuovo record all’indice zero-based **27** nella lista `files/nation/fixture_rules`. Non inserire record in mezzo alla lista. Le competizioni `ita_u20_0` (43344138) e `ita_u20_1` (43344139) usano 27: nel Fix 33 rispettivamente tre e due riferimenti, comprese le fasi. Il torneo estivo usa anch’esso 27. Non applicarlo indiscriminatamente alle coppe esistenti.

Configurazione esatta letta dal Fix 33:

```xml
<record>
					<string id="name" value="Primavera U20 - registration (U18 exempt)"/>
					<boolean id="use_squad_numbers" value="true"/>
					<list id="squad_selection_rules">
						<record>
							<string id="type" value="over_20_players_in_match_squad"/>
							<string id="compare_type" value="less_than"/>
							<integer id="value" value="0"/>
						</record>
					</list>
					<record id="squad_number_registration_periods">
						<unsigned id="id" value="1936618096"/>
						<integer id="squad_numbers_date_ranges_for_transfer_windows" value="2"/>
						<record id="squad_numbers_start_date_auto">
							<unsigned id="id" value="1936614497"/>
							<integer id="max_squad_size" value="25"/>
							<string id="squad_number_flags" value="allow_any_numbers, free_transfers_can_be_registered"/>
						</record>
					</record>
					<string id="squad_selection_value" value="domestic_division"/>
					<boolean id="trialists_can_play_in_competitive_fixtures" value="false"/>
					<list id="squad_selection_eligibility_new">
						<string value="player_ineligible_for_b_team_if_played_majority_of_games_for_first_team"/>
						<string value="player_ineligible_for_first_team_or_reserve_youth_within_three_days"/>
						<string value="under_18_players_are_always_selected"/>
					</list>
				</record>
```

Test 31/12/2026: Alajbegović, Juventus, 16 presenze in Serie A, zero in Primavera 1, una amichevole U20. Le statistiche individuali sono presenti. Il problema residuo è l’amichevole autonoma, non la registrazione di campionato. Non reintrodurre il limite zero registrati prima squadra, già responsabile della scomparsa delle statistiche.

## 30. Fix 30–33 — Torneo Amichevole Estivo Primavera (storico, superato dalle sezioni 33–34)

**Versione approvata all’epoca: Fix 33.** Fix 30 (52 squadre, 13 gironi) superato; Fix 31 (20 squadre, sei gare) non visibile in gioco. Fix 32: copia della fase campionato Youth League, collegamento alla lista `competitions` nazionale, sei gare effettivamente disputate; rimanevano due amichevoli autonome il 1 e 8 agosto 2026. Fix 33: otto gare, rimozione nome fase «Percorso Campionato», autore conferma «Funziona perfetto». Non dedurre da questo che ogni club e ogni stagione siano già stati testati.

### Oggetto e collegamenti da preservare

- Nome lungo e corto: `Torneo Amichevole Estivo Primavera`; abbreviazione `TEP`.
- `large=390027300027300027` è l'identificativo custom effettivamente presente nel Fix 33, originariamente generato per il test; non è un DBID ufficiale SI. Non inventare un equivalente per FM28.
- `rule_group/cup_comps`: record con `large competition`, `use_game_rules=active_comp`, `type=friendly`, lista `match_fixture_rules` vuota.
- `files/nation/competitions`: record con `large competition=390027300027300027`. **Non dimenticare questo collegamento**: assente nel Fix 31, aggiunto nel Fix 32 riuscito.
- `files` record `file=ita_u20_summer_friendly`, `file_type=comp`, `competition` con integer id 1668246896 e large sopra; `type=friendly`, `comp_inactive=false`, `fixture_rules_index=27`, `version=999`, `year=2000`, `year_interval=1`, `base_year=2000`, `level=0` (non è una nuova divisione della piramide), `is_league_fixtures=false`.
- `db_changes`: sei record finali del Fix 33 (DBCI 9703000–9703005). Il primo usa table 55, property 1094992978, record new_value con table 25 e dcty 0; i restanti table 25, nome 1668178285, nome corto 1668509293, abbreviazione 1664314478, nazione 1668183145 (776), contents 1667462249 (DBID 3). Conservare la struttura esatta dal file, non sostituire con una ricetta COPY generica; non inventare DBID per l'oggetto.

### Fase unica

`stages/record`: `id=leag`, `index=0`, `type=league`, `number_teams=20`, `number_rounds=0`, `priority=friendly`, `fixture_order=straight`, `subs_rules=five_from_twelve_max_three_stoppages`. Nessun `stgn` di percorso, nessuna fase successiva. `teams/record`: `id=get_division_teams`, competition integer 43344138 (Primavera 1, non Serie A e non Primavera 2). `custom_fixture_plan`: otto record da 20 campi t001–t020, valore avversario con segno opposto nella riga reciproca. `extra_league_games`: stage 0, minimum_matches=8, maximum_matches=8. `league_rules=allow_random_team_order_for_custom_fixture_plan, allow_random_row_order_for_custom_fixture_plan`; `top_team_are_champions=true`. Copiare la matrice originale; verificare reciprocità, nessun avversario ripetuto e quattro valori positivi/quattro negativi per squadra. Parsing e verifica strutturale del Fix 33 per questo manuale: 8 righe, 8 avversari distinti per ciascuna squadra, 4 positivi per squadra; 80 incontri complessivi.

### Calendario ricorrente: valori XML, non date assolute di gioco

| Riga | Giorno | Giorno/mese template | Ora |
|---|---|---|---|
| 1 | sun | 19 lug 2000 | 18:00 |
| 2 | wed | 22 lug 2000 | 18:00 |
| 3 | sun | 26 lug 2000 | 18:00 |
| 4 | wed | 29 lug 2000 | 18:00 |
| 5 | sun | 2 ago 2000 | 18:00 |
| 6 | wed | 5 ago 2000 | 18:00 |
| 7 | sat | 8 ago 2000 | 15:00 |
| 8 | sat | 15 ago 2000 | 15:00 |

`setup_date` 5 luglio 2000; `draw_date` mer 15 luglio 2000 ore 16:45; `date_range` lug–ago, offset 0; `season_update_day` 13 giugno; `min_clash_days=2`; age check 1 gennaio con offset 1. Nel Fix 32 il calendario reale 2026 era 12, 15, 19, 22, 26, 29 luglio; le due amichevoli autonome erano 1 e 8 agosto. I template non corrispondono letteralmente alle date di gioco: non correggerli solo sulla base del calendario civile. Il Fix 33 è stato confermato funzionante, ma non abbiamo uno screenshot delle otto date reali di tutte le stagioni.

### Pubblicazione Fix 33

VDF `Aggiorna_FM27_Fix33.vdf`, appid 4530370, publishedfileid 3847441908, contentfolder locale `%USERPROFILE%\Desktop\FM27_Mod`. Nota di rilascio effettiva:

> Added squad registration for Primavera 1 and 2, with U18 players exempt and no overage players allowed. Introduced the Torneo Amichevole Estivo Primavera, an annual preseason friendly league for all 20 Primavera 1 teams, featuring eight matches per club (four home and four away). These changes reduce unwanted first-team player appearances in U20 matches while preserving individual player statistics.

Il VDF è stato preparato, pubblicazione effettiva non confermata. Salvare FMF verificato nella cartella contenuti e usare il BAT abituale. Per il porting futuro allegare questo manuale e il Fix59 completo (o una release successiva approvata); verificare più stagioni, registrazione prima delle gare estive, assenza di amichevoli autonome indesiderate e statistiche di giocatori senior e U20. Non modificare la Primavera 2 per estendere il torneo senza richiesta.

---

## 31. Fix59 — registrazione UEFA Youth League: soluzione confermata dall'autore

**Aggiornamento 01/12/2026.** Obiettivo: lista Youth League indipendente da Primavera e prima squadra, per evitare presenze dei giovani ormai stabilmente utilizzati in Serie A. Risultato riferito dall'autore: «Funziona, nessuna presenza per l'esterno della Juventus». Il riferimento stabile è Fix59; non abbiamo una verifica autonoma nel motore FM né una conferma di tutte le stagioni/club o uno screenshot che documenti ogni schermata di registrazione. Conservare il file esatto.

### Ricetta effettiva del Fix59 (non tornare all'indice 23)

- Individuare `files/record[string[@id="file" and @value="youth_league"]]` e controllare `competition=214404`, `type=club_champions_cup`. La lista delle regole della nazione resta a 28 record zero-based; 23 è un residuo **non utilizzato**, non va assegnato alla Youth League. Non modificare la piramide Italia, le affiliazioni o le regole Primavera.
- Nel record della competizione: **`record id="fixture_rules"` incorporato direttamente**, con `unsigned id="id" value="1719169644"` (identificatore di tipo record `fxrl`), `use_squad_numbers=true`, giocatori con contratto giovanile ammessi, `squad_selection_value=custom_competition`, `store_has_been_registered_for_players=true`. Non impostare `fixture_rules_index` né `use_default_fixture_rules=true` sul record. I tre stage non hanno un indice alternativo. Non aggiungere un gruppo continentale separato.
- Limite in rosa partita: `over_20_players_in_match_squad`, `less_than`, valore 0. Limite lista 25 (nel blocco regole, in ciascuna finestra, e `integer id="max_squad_size" value="25"` nel record comp). `under_18_players_are_always_selected` è l'unico elemento della lista `squad_selection_eligibility_new` della Youth League nel Fix59; non ripristinare per automatismo i due vincoli della prima squadra rimossi nel Fix56. Quelli della Primavera restano intatti.
- Finestre ricorrenti template: 10 luglio 2000 – 7 settembre 2000; 11 dicembre 2000 – 5 febbraio 2001. I campi `day_of_week=mon` sono quelli del file verificato dall'autore: non presumere che i giorni assoluti in tutte le stagioni coincidano con il template. Prima finestra: `do_not_send_news_on_start_day`, avviso 7 giorni. Conservare questi campi durante il porting salvo test specifici.
- **La modifica decisiva tra Fix58 e Fix59 è la rimozione del record `setup_date` della sola Youth League**, che forzava il 5 luglio. Il Fix58 era arrivato al 5/7/2027 e segnalava che la competizione non era ancora impostata alla data di selezione rosa. Non impostare nuovamente quel giorno per cercare di anticipare la registrazione. Lasciare automatica la data di creazione; `draw_date` della fase 0 rimane 8 luglio 2000 ore 16:45, prima gara template 9 settembre nella configurazione che aveva causato il test 2026. `season_update_day` della competizione 13 giugno, `date_range` giugno anno 0 → giugno anno 1, `age_check_date` 1 gennaio con offset 1. Le date non sono universali: ricavare il comportamento dalla nuova versione.
- Partecipanti ripristinate al formato originale; quattro italiane nel percorso lega (26 totali) e una italiana nel percorso campioni. Fase 1 con 20→40→20 squadre nei tre turni (`number_extra_teams` 20,30,0), 10 vincitrici; fase 2 da 32 (22+10). Non usare soltanto squadre inglesi: test Fix55 scartato.

### Blocco effettivo di registrazione Fix59

Da leggere insieme all'intero record comp originale, non importare questo frammento come file autonomo. Il blocco qui sotto è estratto dall'XML; la formattazione è normalizzata per lettura.

```xml
<record id="fixture_rules">
  <unsigned id="id" value="1719169644"/>
  <boolean id="use_squad_numbers" value="true"/>
  <boolean id="youth_contract_players_can_play_in_competitive_fixtures" value="true"/>
  <list id="squad_selection_rules">
    <record>
      <string id="type" value="over_20_players_in_match_squad"/>
      <string id="compare_type" value="less_than"/>
      <integer id="value" value="0"/>
    </record>
    <record>
      <string id="type" value="max_squad_size"/>
      <string id="compare_type" value="less_than"/>
      <integer id="value" value="25"/>
    </record>
  </list>
  <record id="squad_number_registration_periods">
    <list id="squad_numbers_date_range">
      <record>
        <integer id="max_squad_size" value="25"/>
        <record id="squad_numbers_date_range_start_date">
          <string id="day_of_week" value="mon"/>
          <integer id="day_of_month" value="10"/>
          <string id="month" value="jul"/>
          <integer id="year" value="2000"/>
        </record>
        <record id="squad_numbers_date_range_end_date">
          <string id="day_of_week" value="mon"/>
          <integer id="day_of_month" value="7"/>
          <string id="month" value="sep"/>
          <integer id="year" value="2000"/>
        </record>
        <list id="squad_selection_rules"/>
        <string id="squad_number_flags" value="do_not_send_news_on_start_day"/>
        <integer id="number_days_warning" value="7"/>
      </record>
      <record>
        <integer id="max_squad_size" value="25"/>
        <record id="squad_numbers_date_range_start_date">
          <string id="day_of_week" value="mon"/>
          <integer id="day_of_month" value="11"/>
          <string id="month" value="dec"/>
          <integer id="year" value="2000"/>
        </record>
        <record id="squad_numbers_date_range_end_date">
          <string id="day_of_week" value="mon"/>
          <integer id="day_of_month" value="5"/>
          <string id="month" value="feb"/>
          <integer id="year" value="2001"/>
        </record>
        <list id="squad_selection_rules"/>
      </record>
    </list>
  </record>
  <string id="squad_selection_value" value="custom_competition"/>
  <boolean id="trialists_can_play_in_competitive_fixtures" value="false"/>
  <list id="squad_selection_eligibility_new">
    <string value="under_18_players_are_always_selected"/>
  </list>
  <boolean id="store_has_been_registered_for_players" value="true"/>
</record>
```

Subito fuori dal record `fixture_rules` è presente `<integer id="max_squad_size" value="25"/>`. Non aggiungere un secondo record `fixture_rules` o un indice esterno concorrente.

## 32. Cronologia diagnosi 34–59: cosa non ripetere

| Fix | Intervento / esito osservato o riferito |
|---|---|
| 34–40 | Primi tentativi di registrazione Youth League: indice nazionale 23, assegnazioni di fase, finestre e inizializzazione. Non ottenuta lista indipendente funzionante. |
| 35–36 | Riduzione/riprogrammazione del torneo estivo a 6 giornate (20 luglio–8 agosto); questa è la configurazione presente nel Fix59. Non ripristinare le otto giornate del Fix33 automaticamente. |
| 41–44 | Valori `european_squad`, `domestic_cup`, `custom_competition` e regole incorporate: conflitti o registrazione non ottenuta. Configurazioni differenti dal blocco finale. |
| 45–46 | Riferimenti ConIFA e Worldwide: finestre interne; Fix46 anticipa `setup_date` al 5 luglio e `draw_date` al giorno 8; rimuove le due dipendenze UCL stage 2. Il sorteggio avviene ma la registrazione non compare. |
| 47–49 | Prove con gruppo continentale e indice 4, regole nazionali e continentali unite/separate. Verifiche incomplete/bloccate, file Europa separato con squadre mancanti. Non è stato necessario adottare questa architettura. La numerazione Fix49 è stata riutilizzata: identificare il contenuto, non soltanto il numero. |
| 50 | Blocco incorporato con identificatore `fxrl` e rimozione `fixture_rules_index=-1`. Errore `has no squad selected` il 9/9/2026. |
| 51 | Scadenza prima finestra anticipata al 7 settembre; stesso errore. La data è rimasta nel Fix59 ma da sola non risolve. |
| 52 | `use_squad_numbers=true` e ammissione contratti giovanili. |
| 53–54 | Test rimozione esenzione U18 / limiti età. Non conservati: l'obiettivo resta U20 con U18 esenti. |
| 55 | Sostituzione partecipanti straniere con inglesi, conservando le italiane. Stesso errore, poi sul Como U20: non dimostra che ogni club abbia una rosa valida, ma rende poco plausibile una causa limitata ai piccoli club esteri. Modifica annullata. |
| 56 | Ripristino partecipanti originali e rimozione dei due vincoli su presenze prima squadra dalla sola Youth League. Stesso errore. |
| 57 | `european_squad` nel blocco interno: conflitto del valore selezione rosa con altre regole in Europa. Non cambiare Champions/Europa/Conference per aggirarlo. |
| 58 | `custom_competition` nel blocco interno: errore nuovo il 5/7/2027, competizione non ancora impostata alla data selezione rosa. |
| **59** | **Rimuove soltanto `setup_date` della Youth League. L'autore riferisce che funziona e il giocatore senior della Juventus non ha presenze giovanili.** |

Non attribuire il risultato a una sola impostazione indipendentemente da tutte le altre: il Fix59 conserva la combinazione di correzioni precedenti. Il confronto Fix58→59 isola l'ultima modifica, non prova che sia sufficiente applicarla al Fix33 o alla vanilla.

Riferimenti tecnici consultati durante la ricerca: `Worldwide Champions League.xml` (liste e finestre personalizzate); `UEFA REBOOTED - 80s style continental competitions v2.xml` (regole incorporate); `MC - 2026 Start Date - European Competitions.xml` (indice UEFA predefinito, non una lista Youth League personalizzata). Non copiarne automaticamente regole, date, nazioni o ID. Le guide su fusione di regole nazionali e continentali in file multipli non sono la soluzione adottata: il Fix59 mantiene il file unico.

## 33. Torneo Amichevole Estivo Primavera: stato effettivo Fix59

- `file=ita_u20_summer_friendly`, `file_type=comp`, `type=friendly_comp`, `level=0`, `comp_inactive=false`. Nel record comp, nella lista `nation.competitions` e nel `rule_group/cup_comps` il riferimento large è **390027300705310416**; nei record di creazione/rename del `db_changes` rimane **390027300027300027**. Non correggere questa differenza per supposizione: è presente nell'XML base. Verificare i riferimenti effettivi/ID assegnati dall'Editor nella nuova edizione. Il record `rule_group/cup_comps` ha `type=friendly`, distinto da `friendly_comp` nel record avanzato.
- Solo 20 squadre da Primavera 1 `get_division_teams` su 43344138. Stage `leag` 0, `number_rounds=0`, `extra_league_games` min/max 6. Matrice `custom_fixture_plan` 6 righe x 20 colonne, da preservare.
- Date fisse template, ore 18:00: **20, 24, 28 luglio; 1, 5, 8 agosto**. `setup_date` 5 luglio 2000; sorteggio mer 15 luglio 2000 ore 16:45; `season_update_day` 13 giugno. Non modificare il calendario se non richiesto.
- Fix59 usa ancora `fixture_rules_index=27` del campionato Primavera; non è una lista separata per il torneo. La registrazione Primavera è la configurazione confermata dal Fix29.
- Il **Torneo di Viareggio** è un'altra competizione: `file=coppa_internazionale`, DBID 43131832, regola 24. Nel Fix59 la regola 24 è `Viareggio U18`, `over_18_players_in_match_squad` valore 1. L'autore il 01/12/2026 precisa: non è giocabile e partecipano le Under18; **non aggiungere una lista dedicata al Viareggio**. Non cambiare questa regola nemmeno per uniformare l'età con la Primavera.

## 34. Fix60 — lista indipendente per il solo torneo estivo (release approvata dall’autore)

File: `FM27_Italian_Youth_Revolution_60_Registrazione_Torneo_Estivo.xml`.

Il Fix60 sostituisce la singola riga `fixture_rules_index=27` nel record `ita_u20_summer_friendly` con un blocco incorporato ispirato al Fix59 e `max_squad_size=25` a livello comp. Conserva il tipo amichevole, calendario, sorteggio, 20 club, sei gare, tutti i record della Youth League e del Viareggio e l'intero database. Non usare le eventuali varianti 60A/60B; in particolare nessuna lista al Viareggio. Il Fix59 rimane il rollback.

Scelte di test: finestra 16–19 luglio (dopo il sorteggio nominale del 15 e prima della prima partita del 20), senza `day_of_week` per non traslare le date, avviso 3 giorni, numeri liberi e svincolati registrabili come indice 27. I due vincoli di idoneità della prima squadra e l'esenzione U18 sono mantenuti dal precedente indice 27 del torneo, non copiati dalla Youth League dove i primi due sono stati rimossi. L’autore ha approvato il Fix60 come ultima versione. Nelle edizioni future verificare nuovamente che `friendly_comp` applichi la registrazione e distinguere le partite del torneo dalle altre amichevoli autonome. Il `setup_date` del torneo resta 5 luglio: se ricompare l'errore di inizializzazione osservato sul Fix58, confrontare con il Fix59 e investigare questo campo **solo nel torneo** prima di modificare altre cose.

Blocco effettivo del Fix60:

```xml
<record id="fixture_rules">
  <unsigned id="id" value="1719169644"/>
  <boolean id="use_squad_numbers" value="true"/>
  <boolean id="youth_contract_players_can_play_in_competitive_fixtures" value="true"/>
  <list id="squad_selection_rules">
    <record>
      <string id="type" value="over_20_players_in_match_squad"/>
      <string id="compare_type" value="less_than"/>
      <integer id="value" value="0"/>
    </record>
    <record>
      <string id="type" value="max_squad_size"/>
      <string id="compare_type" value="less_than"/>
      <integer id="value" value="25"/>
    </record>
  </list>
  <record id="squad_number_registration_periods">
    <list id="squad_numbers_date_range">
      <record>
        <integer id="max_squad_size" value="25"/>
        <record id="squad_numbers_date_range_start_date">
          <integer id="day_of_month" value="16"/>
          <string id="month" value="jul"/>
          <integer id="year" value="2000"/>
        </record>
        <record id="squad_numbers_date_range_end_date">
          <integer id="day_of_month" value="19"/>
          <string id="month" value="jul"/>
          <integer id="year" value="2000"/>
        </record>
        <list id="squad_selection_rules"/>
        <string id="squad_number_flags" value="allow_any_numbers, free_transfers_can_be_registered"/>
        <integer id="number_days_warning" value="3"/>
      </record>
    </list>
  </record>
  <string id="squad_selection_value" value="custom_competition"/>
  <boolean id="trialists_can_play_in_competitive_fixtures" value="false"/>
  <list id="squad_selection_eligibility_new">
    <string value="player_ineligible_for_b_team_if_played_majority_of_games_for_first_team"/>
    <string value="player_ineligible_for_first_team_or_reserve_youth_within_three_days"/>
    <string value="under_18_players_are_always_selected"/>
  </list>
  <boolean id="store_has_been_registered_for_players" value="true"/>
</record>
```

Dopo il blocco: `<integer id="max_squad_size" value="25"/>`. Validazione effettuata: parsing XML, confronto byte per byte fuori dalla riga sostituita, stessa struttura fasi torneo, stessi record Youth League, Viareggio, Primavera 1/2, rule_group, db_changes; UTF-8/CRLF/tab. Non equivale a una verifica autonoma dell’Editor o del gioco. L’autore ha successivamente confermato la scelta del Fix60 per la pubblicazione.

## 35. Porting FM28 e successivi: procedura di verifica

1. Salvare questo manuale insieme all'XML canonico **Fix83**; recuperare i Fix precedenti dallo storico solo per una diagnosi circoscritta. Esportare le regole vanilla della nuova versione. Prima verificare ID reali, tipi comp, tipi squadra, indici locali e campi disponibili nell'Editor. Non dare per garantita compatibilità XML/FM27→FM28.
2. Riprodurre il progetto per blocchi: U23 senior, Primavera 1/2 e indice nazionale 27 (o equivalente), coppe giovanili, Viareggio, Youth League, torneo estivo. Verificare prima la base italiana e poi l'intero file. Non rimuovere i record vuoti nelle liste indicizzate; non modificare altre coppe UEFA. Usare il file unico come riferimento, non concatenare XML nazionali e continentali a mano.
3. Per la Youth League mantenere le tre fasi e le qualificazioni interne; preservare la registrazione `custom_competition` incorporata con identificatore del record riconosciuto dalla nuova build. Non imporre `setup_date` del 5 luglio. Verificare che il primo turno abbia una rosa selezionata e il passaggio al luglio successivo avvenga senza errore.
4. Importare XML, verificare regole con l'Editor; solo l'Editor può scrivere lo stato `verf`. Salvare FMF, avviare nuova carriera (non un save precedente). Testare più stagioni e soprattutto il 9 settembre e il passaggio alla stagione successiva. Controllare calendario, risultati, statistiche, partecipanti, schermate di registrazione e possibilità di usare giocatori U18 esenti, con attenzione a un giocatore U19/U20 stabilmente in prima squadra. Confermare che i giovani legittimamente registrati disputino le gare, non soltanto che un senior abbia zero presenze.
5. Test specifico Fix60: verificare apertura/chiusura effettiva della lista del torneo prima della prima giornata estiva, 6 partite per club, limite 25, esenzione U18, indipendenza dalla Primavera e dalla Youth League, disponibilità in campo dei giocatori con contratto giovanile. Verificare eventuali amichevoli autonome separate dal torneo: una lista del torneo non controlla necessariamente quelle gare. Se il tipo `friendly_comp` non applica la registrazione, ripristinare Fix59; non trasformare il torneo in competizione ufficiale senza autorizzazione dell'autore. Lasciare il Viareggio invariato.
6. Dopo ogni test annotare nome esatto del file, modifica XML minima, messaggio/data/club dell'errore, screenshot, stagione, esito Editor e in carriera. Se fallisce, ripartire dall'ultimo file stabile e modificare una sola variabile o un blocco motivato. Aggiornare questo manuale e l'identificazione della release soltanto dopo esito positivo.

### Identificazione dei file archiviati

| File | SHA-256 |
|---|---|
| `FM27_Italian_Youth_Revolution_59_Test_Data_Creazione_Automatica.xml` | `2b7add1c6927d9475b1ee4e6762fd460df2ca476386446a6236a74858379d3ed` |
| `FM27_Italian_Youth_Revolution_60_Registrazione_Torneo_Estivo.xml` | `6f6801cab71879f7bfd0ca966b3d7d4253f660cb3897a67eb118aae026dae75b` |

Stato di questa sezione: i due file e hash qui sopra sono riferimenti **storici** del 1° dicembre 2026. La base corrente è Fix84, documentata in fondo al manuale e nello stato FM28 iniziale.


## 36. Cartella FM, GitHub e pubblicazione Fix60 (storico)

- Questa sezione fotografa la pubblicazione Fix60 del 1° dicembre. Il repository di lavoro corrente è `fm27-italian-youth-revolution`, su `main`: https://github.com/Matt7046/fm27-italian-youth-revolution. Conservare `.git`, mantenere un solo XML canonico e salvare le revisioni con commit Git.
- Fix60 definitivo per scelta dell'autore: rinominare l'XML senza cambiarne i byte. Il Fix59 resta il riferimento di rollback. Il manuale non impone di ricreare file intermedi nel repo.
- `RELEASE_NOTES.md`: note in italiano e inglese. Il vecchio `Aggiorna_FM27.vdf` è archiviato fuori dal repository; per un nuovo rilascio usare lo stesso articolo Steam (appid 4530370, publishedfileid 3847441908, da riconfermare in caso di cambio versione del gioco) con un VDF aggiornato. Il percorso contenuti deve contenere solo l'FMF definitivo generato dal pre-game editor, non l'intero repository; non includere `.git`, sorgenti, manuali o file di test nel payload Workshop.
- Il VDF riprende il profilo Windows del precedente VDF (`%USERPROFILE%\Desktop`); verificare il percorso effettivo prima della pubblicazione. Non rimuovere la vecchia cartella finche' non sono stati conservati gli eventuali file utili non tracciati da Git, soprattutto gli FMF.
- Non dichiarare effettuati push, pubblicazioni o salvataggi nel PC senza riscontro effettivo. Il pacchetto preparato il 01/12/2026 contiene l'XML Fix60 rinominato, questo manuale, note e VDF; non un FMF verificato.

## 37. Fix61 — prima finestra di registrazione UEFA Youth League

- Nel Fix60, il 2 settembre 2026 la notifica di apertura per l’Inter Under 20 compariva con la finestra già indicata come chiusa e il contatore a 0/25.
- Fix61 rimuove i due campi `day_of_week=mon` dalle date della sola prima finestra Youth League. Restano 10 luglio e 7 settembre del template. La finestra invernale conserva i suoi vincoli.
- Nel test riferito dall’autore la finestra si è aperta. Conferma selezione nel Portale ha ripristinato i 13 giocatori suggeriti dallo staff. Da Rosa → Registrazione della rosa → UEFA Youth League la conferma manuale ha salvato la selezione. L’idoneità dopo la chiusura resta da verificare. Il caso dei prestiti riguardava giocatori ceduti ad altri club dal direttore sportivo.
- XML canonico Fix61 con SHA-256 `57e96183acba60c2e19af8132ce2eec635acad6e6f60091a01f54aea95433541`. L’FMF per il Workshop è quello salvato dall’Editor il 1° dicembre 2026 alle 18:23. Il commit di Fix60 resta il riferimento per il rollback.

## 38. Fix62 — Youth League e Coppa Primavera

L’autore ha confermato il funzionamento del test congiunto. Fix61 resta il riferimento precedente nello storico Git.

- UEFA Youth League. Rimosso `store_has_been_registered_for_players=true`. Impostato `remove_if_no_valid_squad_selection_rules=false` nel record dei periodi. Restano le due finestre di Fix61. La correzione segnalata nel rilascio riguarda l’avviso «Non registrato» per giocatori comunque idonei a scendere in campo.
- Coppa Primavera. Tipo di competizione `cup` e registrazione `domestic_cup` con regole incorporate. Limite di 25 giocatori, esenzione Under 18 e vincoli sulle presenze in prima squadra. Le finestre del template sono 1–14 settembre e 1° gennaio–5 febbraio.

XML approvato SHA-256 `BBD94A33E3ED8B6B311A21BE2021CDD3F707B4CB294C4479158C2E73BE802D8B`. FMF salvato il 2 dicembre 2026 alle 06:44:38, ora di Roma, SHA-256 `91034F6F0AA588CBC0834C2D30F8386E2C38E0065755303AFB06AA8CE0B77177`.

## 39. Fix63 — Supercoppa Primavera e regole di eleggibilità nelle due coppe

- Supercoppa Primavera, DBID 43344161. Il vecchio indice 26 è sostituito da regole incorporate con registrazione `custom_competition`, limite 25, esenzione Under 18 e finestra 1–25 ottobre. Il tipo resta `cup`. Categoria separata da `domestic_cup` della Coppa Primavera. Calendario, partecipanti e disciplina invariati.
- Rimosso esclusivamente dai blocchi incorporati di Coppa e Supercoppa il vincolo `player_ineligible_for_b_team_if_played_majority_of_games_for_first_team`. Il vincolo dei tre giorni resta presente. L’autore ha verificato il ritorno alla selezionabilità nella Supercoppa dopo la rimozione. Il Fix63 applica la stessa correzione alla Coppa.
- Coppa Primavera. Finestre confermate dall’autore per questa versione, 1–14 settembre e 1° gennaio–5 febbraio.

XML approvato SHA-256 `42216BCD8BDD21095508C2E820F6ABDB58F341993C1E47FC7F09A17FF960573A`. FMF salvato il 2 dicembre 2026 alle 08:19:20, ora di Roma, SHA-256 `7782FD038740710A51393D56E28E04A1ECDCC67AE2CDC0C1FB10166E40151097`.

## 40. Fix64 — Coppa Italia Primavera

- Tutti e cinque i sorteggi usano la data del preliminare a fine agosto. Lista dedicata dal 5 al 9 settembre, minimo 15 e massimo 25 giocatori, con esenzione Under 18. Configurazione verificata in gioco.

## 41. Under 18 giocabili e rose iniziali 2026/27

Il file di test è `FM27_Test_Classe_2008_Under_20.xml`. I nomi dei file in questa sezione si riferiscono alla cartella di lavoro `outputs`. Fix64 rimane il riferimento del repository per la Coppa Italia Primavera.

### Club e gironi

Il Campionato Allievi A/B comprende i gironi A, B e C. Il modello verificato dall’autore sulla Lazio usa un club affiliato Under 18 di tipo C e un’Under 20 come seconda squadra. Per riprodurlo, selezionare direttamente l’affiliata tramite `get_specific_team`. Nel club madre rimuovere la riga della riserva giovanile interna duplicata e l’opzione che crea la riserva Under 17. Conservare i legami delle eventuali Under 23. Il controllo eseguito sulla Lazio consiste nell’aprire la rosa dalla prima squadra e verificare che compaia una sola Under 18, accanto all’Under 20.

### Assegnazione iniziale dei giocatori

- Per la stagione 2026/27, il confine tra Under 18 e Under 20 è il **1° gennaio 2009**. I giocatori del vivaio nati dal 1° gennaio al 31 dicembre 2008 vanno alla Under 20 anche se hanno ancora 17 anni il 21 luglio. Per le Under 18 il test include i quindicenni, i sedicenni e i diciassettenni nati dal 2009, usando il 21 luglio 2026 come data di riferimento per l’età.
- Prima di assegnare un giocatore alla Primavera, confrontare club di contratto, prestiti e rose della prima squadra e delle seconde squadre senior. Kerim Alajbegović, ID persona `2000330855`, resta alla Juventus prima squadra. Per Catania manca un’affiliata Under 20 nel salvataggio di prova. Per Union Brescia il salvataggio identifica «Brescia Under 20» come affiliata.
- Usare il modello esportato dall’Editor per Duje Slatina. Il record persona ha `database_table_type=1` e `property=1348695145`. In `new_value`, `Ttea` contiene l’identificativo completo dell’affiliata e `DBID` il suo ID database. Usare il campo persona `unique_id` dell’export, verificare l’identificativo completo nel database e aggiornare l’eventuale record di assegnazione già presente. Ogni giocatore deve avere una sola destinazione.
- Nel file di test finale risultano **719 assegnazioni dirette alle Under 18 e 888 alle Under 20**, di cui **661 per la classe 2008**. Sono conteggi dei record XML per le rose iniziali. Il comportamento nelle stagioni successive richiede una verifica in carriera.

### Torneo di Viareggio e Workshop

Il Torneo di Viareggio, DBID `43131832`, è classificato come **Coppa Nazionale**. Nel database competizioni il campo `dbty` ha valore `4` (`database_table_type=25`, `property=1684173945`). Nelle regole avanzate il tipo è `cup`. La categoria della competizione e i requisiti d’età dei partecipanti sono impostazioni distinte.

Titolo preparato per Steam Workshop: **FM27 – Italian Youth Revolution | Playable U23, U20 & U18 Leagues**. La copertina è `Italian_Youth_Revolution_U23_U20_U18.jpg`; il testo inglese e italiano è in `Workshop_U23_U20_U18.txt`. Per questa versione sono stati controllati i record XML e predisposti i materiali. Il 4 dicembre 2026 l’autore ha confermato il funzionamento e approvato il rilascio Fix65.

## Fix69 (4 dicembre 2026): affiliazioni e città

- Il Fix68 estende il modello Lazio del Fix67 a 37 coppie Under 20–Under 18. L'Under 20 è il club principale; affiliazione diretta permanente e passaggio libero attivo. Trento, Catania e Crotone non ricevono un nuovo collegamento.
- Il Fix69 mantiene i 37 collegamenti e compila 67 campi Città mancanti; corregge inoltre la città di Como Under 20 e Monza Under 20.
- XML approvato: SHA-256 `b812bbfc63d91872cf152f6db68590e8757fce136f6dcce2ff2c4230432d47a5`.
- FMF confermato dall'autore: salvataggio del 4 dicembre 2026 alle 14:07:20 (+01:00), SHA-256 `358f98159e80faef3d1871f11257382f10224996eefdb43c17668302858b31ce`.
- Rilascio Fix69 con il nuovo nome FM27 – Italian Youth Revolution  Playable U23, U20 & U18 League: XML invariato. FMF risalvato il 4 dicembre 2026 alle 14:54:37 (+01:00), SHA-256 f6214f723551d0dabbe5a563d84bb35cfbb4c743446656a363c8a3598d40ec57.

## Fix79 — Coppa Italia Primavera dalla seconda stagione

La fase di coppa seleziona le 20 affiliate di Primavera 1. È stato rimosso il requisito che la faceva attendere i playoff di Primavera 2 e la selezione delle squadre dipende dalla divisione corrente. Nel calendario la finale usa il nome fase standard dell’Editor. Il sorteggio resta a fine agosto e le liste si chiudono il 9 settembre.

## Fix80 — Finale playoff Primavera 2

Nel file `ita_u20_1`, fase `prom`, l’ultimo turno usa l’ID 20 (Finale) nel nome del turno, nella data della partita e nei due esiti del turno. Il vincitore è promosso in Primavera 1.

## Fix81 — Registrazione Coppa Primavera

La Coppa Primavera (DBID 43344160) usa `domestic_cup` per la selezione della rosa. L’XML cambia esclusivamente questa impostazione rispetto al Fix80. Nel test riferito dall’autore, la lista della Coppa Primavera resta visibile dopo aver ricaricato il salvataggio.

SHA-256 del FMF fornito dall’autore: `c30d2420203fc6720d691a5627647eb7c07d948a2df6ad652e8296b43f99adc8`.

## Fix82 — Affiliate e calendario UEFA Youth League

- Nel nuovo salvataggio controllato dall’autore, Under 23 e Under 20 non mostrano più gli stessi giocatori; l’Under 18 ha una rosa distinta. I collegamenti dei club madre e delle affiliate sono stati corretti usando i modelli Roma e Inter secondo la presenza dell’Under 23.
- La fase campionato della UEFA Youth League ha 36 squadre e un piano di sei giornate con 18 partite ciascuna. Ogni squadra incontra sei avversarie diverse, tre in casa e tre fuori. Restano 22 posti dalla fase campionato e 10 dal percorso campioni per la fase successiva. L’autore ha confermato in carriera il funzionamento del passaggio.
- XML sorgente del 15 dicembre 2026 alle 20:55:14 (+01:00), SHA-256 `249e523a2d65a767b36abde89ff96c620bc85e18cdf2e691b58d522df2d472c8`. FMF salvato dall’Editor il 15 dicembre 2026 alle 21:04:51 (+01:00), SHA-256 `08f8d47dab7c341b8cc22f33546bdf860531a5ca3cd468b5bf6cf42c2b83bfa9`.

## Fix83 — Selezione Youth League più vicina alla Champions

- La fase campionato recupera le giovanili dei club qualificati alla Champions attraverso selettori per nazione; le italiane della Primavera sono aggiunte separatamente. La selezione e il sorteggio aspettano la conclusione delle qualificazioni della Champions. Il limite dei selettori per nazione è sette, salvo il caso finale dell’Austria senza limite. Non confondere le regole di qualificazione con i selettori della fase 0.
- Nel salvataggio del 7 marzo 2030, la stagione 2029/30 mostra 36 squadre, sei giornate da 18 partite, sei avversarie distinte e tre gare in casa per squadra. La classifica coincide con i 108 risultati. Le prime 22 della classifica e dieci qualificate dal percorso campioni formano i sedicesimi a 32 senza duplicati; gli ottavi sono stati giocati. La stagione 2028/29 è arrivata alla finale.
- Il confronto 2029/30 con la Champions è **34/36**: tutti i 32 club non italiani coincidono. In Italia coincidono Inter e Roma; Milan e Napoli sono in Champions, Atalanta Under 20 e Juventus Under 20 in Youth League. Questo è il limite noto della Fix83, da non descrivere come una corrispondenza esatta.
- I 54 club Under 20 e i 40 Under 18 nominati nell’XML hanno valore semiprofessionistico `2`. Corretti i nomi illeggibili del Südtirol Under 20 e i soprannomi di Bologna e Cagliari già corrotti nel file precedente alle modifiche alla Crimea.
- XML canonico SHA-256: `f4dedc8e72e44f6afd217cbf45781a6863aea2ce2a06b7fbe5bcecdfdcde5c6d`. FMF esportato dall’Editor SHA-256: `3b4314578abbbe36da38790c7797ccad3bdf1b7aa0bf13c3d0943e94fe09aa0c`.

## Fix84 — Affiliazioni dei club Under 20 (18 dicembre 2026)

- Nei file Fix82 e Fix83, 23 Under 20 avevano nei due record completi `property=1130456684` un club madre errato. Le modifiche successive dei singoli campi indicavano il club corretto, ma nell’Editor prevalevano i record completi: il caso Lazio Under 20 → Pescara è stato osservato direttamente dall’autore.
- I record completi ora puntano al club madre previsto per Pescara, Como, Cesena, Sassuolo, Bologna, SPAL, Parma, Monza, Roma, Lazio, Frosinone, Torino, Novara, Fiorentina, Empoli, Palermo, Cagliari, Lecce, Genoa, AlbinoLeffe, Spezia, Brescia e Hellas Verona Under 20. Per Brescia Under 20 il club madre è **Union Brescia**, non il vecchio Brescia; il collegamento della Union Brescia Under 18 alla stessa Under 20 resta presente.
- Modificati solo i riferimenti di affiliazione interessati rispetto alla Fix83. L’autore ha verificato **7/7 campionati** nell’Editor e salvato l’FMF il 18 dicembre 2026. La verifica in una nuova carriera e nelle stagioni successive rimane da eseguire.
- XML canonico SHA-256: `58345ce611ffde9cbaf8f51a4fe84b91513b08588ec21a2d70f3d63f9c6131f1`. FMF Workshop SHA-256: `0e0f17459a98e46ae5e130d96f15d7f30e7f4b3ad823edbb24f16a737efde99b`.

## Fix85 — Registrazioni dopo salvataggio e caricamento (18 dicembre 2026)

- File canonico: export Editor delle 13:58, con **26 file di regole avanzate** e **8.722 modifiche al database**. L'FMF è stato salvato alle 13:55. L'Editor mostrava **7/7 campionati verificati** sul file consueto.
- La Youth League giocabile usa il nuovo DBID `2000590546`, con tre fasi; il Torneo di Viareggio giocabile usa il nuovo DBID `2000590545`, con due fasi. La Youth League originale, DBID `214404`, non ha più fasi nelle regole avanzate. Non ripristinare per errore le fasi del vecchio record.
- Secondo la prova riferita dall'autore, le liste di registrazione del Campionato Nazionale Allievi, della UEFA Youth League e del Torneo di Viareggio restano funzionanti dopo aver salvato e ricaricato la carriera. La verifica 7/7 dell'Editor non sostituisce questa prova in gioco.
- I loghi facoltativi per le due nuove competizioni sono in `Graphics/Italian Youth Revolution - Loghi Competizioni/` con un `config.xml` che mappa entrambi i nuovi ID. Copiare la cartella in `Documents\Sports Interactive\Football Manager 27\graphics\logos\`, quindi ricaricare la skin o riavviare FM27.
- SHA-256 XML canonico: `191d0670e3274e23ecfae089f4f69d92f1d1f84733d437371e8790bb372a84aa`. SHA-256 FMF Workshop: `d8b895e4bbc4432bf351bf1d9e7a708148a38d3a1580593986f6fe893b5b8241`.

## Fix86 — Under 23, assegnazione giovani e reputazioni (18 dicembre 2026)

- Base: ultimo export dell'autore delle 18:49, con 27 file di regole e 8.733 modifiche database. Rispetto alla prova precedente, tre record di affiliazione dei club madre interessano le Under 23 di Juventus, Milan e Atalanta. L'autore ha confermato il comportamento in gioco e ha riferito che la CPU assegna i nuovi giovani alle Under 18 dei club senza Under 23.
- L'export comprende le regole della Premier Division International Cup U21 nel gruppo Italia. Due iscrizioni Juventus/Zebre sono sostituite con Arsenal e quella del Milan con Liverpool. Nella prova precedente l'iscrizione della Juventus aveva creato una Juventus Under 21 fittizia; controllare questo effetto nelle future coppe riserve.
- Nell'Editor, le 40 Under 18 italiane mostrate nell'elenco avevano reputazione 1000. Per ciascuna delle 37 coppie Under 20/Under 18 abbinate, Fix86 imposta l'Under 20 a 1000 e la rispettiva Under 18 al valore che aveva l'Under 20 (tra 1100 e 2200). Sono 74 nuovi record di reputazione, per un totale di 8.807 modifiche database. Le tre Under 18 senza coppia corrispondente non sono state modificate.
- Dopo l'importazione nel database pulito e il salvataggio, l'Editor FM27 ha verificato **7/7 campionati**. L'FMF è stato salvato nuovamente dopo la verifica. L'autore ha confermato che la Supercoppa Primavera è giocata dalle Under 20. Il comportamento di assegnazione dei giovani dopo lo scambio delle 37 reputazioni va ancora seguito in una nuova carriera.
- SHA-256 XML canonico: `451936cf8e5ea79bdc00f3c565b1413fdc461e1ebcd5820bf0aa00bc23459460`. SHA-256 FMF Workshop: `e2d2780e100f4a8169664e6d5b2a99e3f8dc9db6902b22b1284138b12ab3bae6`.

## Fix87 — Storia delle competizioni giovanili (18 dicembre 2026)

- Fonte: `cambio storia.xml` esportato dall'autore, con 27 file di regole e 8.863 modifiche database. Il file finale conserva queste 8.863 modifiche e aggiunge 247 correzioni puntuali alla storia, arrivando a 9.110 record. Non contiene i sei record di competizione temporanei usati per recuperare gli elenchi storici.
- I riferimenti ai club creati sono stati aggiornati nelle storie di Primavera 1 (61), Supercoppa Primavera (21), Campionato Allievi A/B (52), Supercoppa Allievi (10) e Viareggio (103). Nelle prime due si usano le Under 20; nelle altre le Under 18 quando esiste l'affiliata corrispondente. I 54 anni della Coppa Primavera già modificati dall'autore sono stati controllati senza riscriverli.
- Nell'export finale la regola `ita_u18_super_cup` usa due `get_last_winner` riferiti entrambi al Campionato Allievi `43344143`, seguiti da `get_registered_teams`. L'autore ha confermato che questa duplicazione è voluta per i primi due posti. Nel secondo selettore XML il flag `use_runner_up` risulta `false`: conservare il file verificato dall'autore e controllare le partecipanti effettive in una nuova carriera se si modifica di nuovo la regola. Date e regole delle partite non sono state modificate.
- Nell'export finale la data nazionale della prima partita della Champions League `1301394` è l'8 settembre 2026. Non confonderla con le date delle partite della Youth League.
- L'autore ha verificato **7/7** campionati nell'Editor e salvato l'FMF dopo la verifica. L'XML canonico finale ha SHA-256 `cf71293d6becd11acd7c937bd794d6619dbfe3ffc9b11fbf31c9c17be07ef272`; l'FMF Workshop ha SHA-256 `d72eb819bcf4dab250f73342cd6b1399a73ef28560376d86ab7941dbdaa2f7d7`.
