# Manuale di contesto per scrivere XML di Football Manager 27

Questo file non è la documentazione pubblica dell'editor. Sono i fatti di questo progetto, verificati sul file e sulle carriere. ChatGPT non li trova su internet. Se un fatto qui contraddice una guida generica, vince questo file.

## File che conta

- Unico file da modificare: `C:\Users\matte\Documents\Sports Interactive\Football Manager 27\editor data\test.xml`
- Il gioco non legge l'XML. Legge `test.fmf` nella stessa cartella, e solo dopo un salvataggio nell'editor, e solo in una carriera nuova.
- Una sessione dell'editor già aperta, se salva, riscrive `test.xml` con la versione vecchia. Prima di ogni prova: chiudere l'editor senza salvare, riaprire `test.xml`, salvare, carriera nuova. Un salvataggio già iniziato non vede le modifiche.
- Codifica: UTF-8 senza BOM, fine riga CRLF, indentazione con tab. Il primo byte deve essere 60 (`<`).
- PowerShell è l'unico interprete disponibile. Python e node non sono installati. Uno script che scrive XML va cancellato dopo l'uso. Non rieseguire script vecchi.
- Dopo ogni scrittura: `[xml]` / `XmlDocument.Load` su `test.xml`. Se non carica, non dire di provarlo in gioco.
- Non scrivere `verf`. La spunta Verificato la mette solo l'editor dopo un test regole pulito.
- Non toccare `Aggiornamento dei dati e del campionato.xml`, i file v2, `Original.xml`, `formato youth league.xml`, `test - prima della formula.xml`. `test - buon punto.xml` è un punto di ripristino e non si sovrascrive. `Campionato Primavera nostro.xml` è la copia della shell e non sta dentro `test.xml`.

## Come è fatto il record

Radice `<record>`. Dentro: `rule_group`, `files` (nazione e competizioni), `db_changes`.

Busta attuale: `rule_group` version 0; `PLgn` intero 0 dopo `use_game_rules` true; `ita_comps` ha `PLgn` male; `SubF` `./europe/ita/men/`, `./europe/ita/men/leagues/`, `./europe/ita/men/u20/`; `EdBr` interno `fm27-dev-rulegroups`; `EdBr` radice `fm27-rel-04-update1`; `orvs` 2700; `svvs` 2700; `verf` vuoto; version 3756; `rule_group_version` 1687; beta false. I `db_changes` hanno version 3756.

Un record `files/comp` con un id competizione **sostituisce** tutte le regole base di quella competizione. Non si aggiunge uno stub per una coppa che non è nel file.

Il saldo netto dei record del file Italia convertito resta -58. Il saldo delle liste resta 0. Non "correggerlo" a 0. Un record autochiudente non aumenta la profondità.

## Due formule diverse per il large

Per nazioni e competizioni, se i 32 bit alti sono uguali ai 32 bit bassi:

`large = DBID * 4294967297`

Per le squadre affiliate di questo file la formula simmetrica è sbagliata. I bit alti sono quelli del club, i bit bassi sono il DBID della squadra:

`team_large = (club_db_unique_id >> 32) * 4294967296 + team_DBID`

Controllo Inter, già verificato: club high 446711104, team DBID 2000778270, large 1918609584440833054.

L'ID unico che l'editor mostra nella colonna squadra (20007782xx) è il DBID, i 32 bit bassi. Non è il large. Non usare l'id del club come `Ttea`. Non inventare DBID. Non usare gli id alti di sortitoutsi.

## Puntatore squadra

`get_specific_team` che prende l'affiliata stessa, senza `reserve_type` e senza `ignore_teams`:

```xml
<record>
  <string id="id" value="get_specific_team"/>
  <record id="team">
    <unsigned id="id" value="1952801133"/>
    <large id="Ttea" value="LARGE"/>
    <integer id="DBID" value="TEAM_DBID"/>
  </record>
</record>
```

`1952801133` è il fourCC del record squadra. `1416914273` è il fourCC `Ttea`.

La variante con `ignore_teams` true e `reserve_type_1` 18 prende la Under 20 di gioco della prima squadra, non l'affiliata. Non usarla sulle 20 affiliate.

## Proprietà usate nei db_change

| id | cosa è |
|---|---|
| 1954115685 | type dell'affiliazione |
| 1668441972 | squadre registrate, fourCC crgt |
| 1668183145 | nazione Nnat |
| 1668178285 | nome lungo cnam |
| 1668509293 | nome corto csnm |
| 1664314478 | tre lettere c3ln |
| 1130657385 | divisione |
| 1634100844 | club padre dell'affiliazione |
| 1129542259 | lista squadre riserve |
| 1130456684 | lista affiliazioni |
| 1818588780 | livello. Un new_value 5 qui è il livello 5, non Squadra C |
| 1668313956 | cpsd, la casella giocabile |
| 1851880553 | puntatore nazione |
| 1131307373 | nome club |
| 1131638381 | nome corto club |
| 1668246896 | puntatore record competizione |
| 1413705326 | soprannome |
| 1415870057 | Tdvi, divisione riserve |

`lsop`: 0 azzera, 1 aggiorna l'olvl che combacia, 2 aggiunge, 3 toglie. Se l'olvl non combacia, l'operazione viene ignorata. `cpsd` dentro l'olvl è la fotografia del database e resta false se nel database è false. `cpsd` dentro `new_value` è il valore che si scrive.

## Tipi di affiliazione e tipi di riserva

Menu affiliazione, enum da 1: 1 Normale, 2 Affiliata, 3 Satellite, 4 Squadra B, 5 Squadra C, 6 Società 2, 7 Società 3, 8 Seconda squadra, 9 Buone relazioni, 10 Amichevoli frequenti, 11 Club giovanile condiviso, 12 Vivaio regionale, 13 Squadra b o c dismessa, 14 Club di sesso opposto.

Non esiste un tipo affiliazione "Under 20". Il tipo 18 su questa lista è invalido.

`reserve_type` 18 è il modello Under 20. `reserve_type` 12 è il modello Under 18 (usato da `ita_u18_0`, competizione 43344143, `fixture_rules_index` 4).

Inter: la prima squadra resta tipo 4 Squadra B e resta in Serie C. L'Under 20 giocabile di Inter è tipo 5 Squadra C sul club 1918609584440295779, campo 1954115685. Non rimetterla a tipo 4. Non copiare B/C su Milan, Juventus e Atalanta finché non viene chiesto. Il `new_value` scritto sulle altre (proprietà 1130456684) è tipo 4. I valori 5 intorno alla riga 41769 stanno dentro snapshot `olvl`, non sono il valore scritto.

Le affiliate restano giocabili: `cpsd` true sui record affiliazione Under 20, fuori da `olvl`. Non spegnere `create_u20s` in blocco.

Nazione, schermata riserve: `reserve_teams` resta `create_u20s, create_u18s`. `u20_team_type` resta `first_youth_team_disabled`. Non scrivere il token `u20`. Record nazione intorno alle righe 381–394: `reserve_type_1` tipo u20, `reserve_type_2` tipo u18, entrambi `reserve_leagues` custom, `league_comps` e `cup_comps` vuoti. `league_comps` vuoto vuol dire che il gioco usa l'assegnazione Under 20 di base, cioè Primavera 2 / 43344139. Non puntare `league_comps` su 43344138: tutte le Under 20 italiane di gioco entrerebbero nel campionato da 20.

## Competizioni che non vanno confuse

| cosa | DBID | large | file | note |
|---|---|---|---|---|
| Campionato Primavera giocato | 43344138 | 186161655226654986 | ita_u20_0 | attiva, type division, livello 4, fixture_rules_index 7. Non rimetterla u20_division |
| Primavera 2 di gioco | 43344139 | 186161659521622283 | ita_u20_1 | inattiva. Nel file ci sono DUE record ita_u20_1. Entrambi restano comp_inactive true. La Tdvi delle Under 20 di gioco punta qui |
| Oggetto rinominato per sbaglio | basso 2000228927 | 4097315729126789695 | db_change | era "Italian Under 20 Primavera 4". I bit alti non sono 2000228927. Non è la shell |
| Shell | basso 2000228927 | 4097315729127151310 | non in test.xml | stesso basso, bit alti diversi. Non trattarli come lo stesso oggetto |
| Campionato U18 che genera partite | 43344143 | | ita_u18_0 | type u18_division, indice 4, reserve_type 12, 3 gironi figli 43344150 / 43344151 / 43344152. In gioco si chiama Campionato U17 A/B. Non rubare quegli id per il Viareggio |
| Youth League | 214404 | 920858168345988 | youth_league | 214404 * 4294967297. database_table_type 25. type nel file salvato: league_cup. Valore file: youth_league |
| Torneo di Viareggio | 43131832 | 185249807899698104 | coppa_internazionale | type cup |
| Coppa Primavera | 43344160 | 186161749715935520 | ita_u20_cup | |
| Supercoppa U20 | 43344161 | | ita_u20_super_cup | venerdì 3 novembre, 2 squadre, dont_add true. Non è il crash del 2 novembre |
| Coppa Italia | 1301412 | | ita_cup | main_cup, livello 0, niente setup_date |
| Coppa Italia Serie C | 1301413 | | ita_c_cup | livello 2 |
| Coppa Serie D | 43163373 | 185385275463212781 | ita_c_cup | livello 3. Non riscrivere, non spostare la retrocessione della Serie D qui |

Il primo intero `43131832` del file non è l'intestazione del Viareggio. Compare dentro altre competizioni. L'intestazione vera è quella seguita da version 999, type cup, e dal tag file `coppa_internazionale`. Uno script deve ancorarsi al tag `youth_league` e poi a `coppa_internazionale`, oppure al Ttea 888494517815178259. Mai al primo `IndexOf` di 43131832: è già successo due volte e ha rotto il file.

Due descrizioni nulle nel file, shell u20 basse italiane, file `ita_u20_3`: DBID 2000121413 large 8590456058864430661 e DBID 2000228948 large 1591660576331699939. Non sono la Egyptian League Cup. Il log che dice "Egyptian League Cup, rules don't have a description" è la competizione base, scritta a ogni caricamento. Non è il crash. Non aggiungere uno stub 2000183629.

## Livelli e piramide

0 Serie A, 1 Serie B, 2 Serie C, 3 Serie D. Il quinto slot di `division_levels` è la Primavera ufficiale 43344138 al livello 4 (large 186161655226654986). Non spostare i livelli. Non mettere la Primavera nello slot 0. Non puntare la retrocessione della Serie D sulla Primavera. La Serie D retrocede ancora nel padre Eccellenza ufficiale 43078059. Le serie sotto continuano a promuovere. Non sigillare la piramide alla Serie D. Non riattivare il contenitore inattivo come campionato giocato né come divisione dei club.

Esclusioni che restano fuori dalla Primavera, via `db_random_id` che le sposta da 43344138 a 2000121414: 8600301, 8600303, 8600305, 8600306, 8600307, 8600309, 8600310, 8600311. I sette nomi sono Pescara, SPAL, Frosinone, Novara, Palermo, Spezia, Brescia. I loro DBID sono i buchi della sequenza 20007782xx: 8246, 8251, 8256, 8258, 8261, 8266, 8267. Non rinominare di nuovo Pescara, SPAL, Frosinone. Non inventare club. Como città è ancora Napoli 532. Monza città è ancora Udine 575. Non inventare i DBID delle città.

## Le 20 affiliate del campionato

DBID squadra e large. Senza `reserve_type`.

| club | DBID | large |
|---|---|---|
| Juventus affiliata | 2000778245 | 1895563163592651781 |
| Como | 2000778247 | 1291021335287395335 |
| Roma | 2000778254 | 2424432920887391246 |
| Lazio | 2000778255 | 1488306796853556239 |
| Fiorentina | 2000778259 | 888494517815178259 |
| Atalanta | 2000778269 | 780708568310576157 |
| Inter | 2000778270 | 1918609584440833054 |
| Milan | 2000778271 | 217882971372352543 |

Il campionato è 20 squadre, andata e ritorno, 38 giornate. `number_teams` 20, `calculated_number_rounds_from_matches` 38, `number_dates` 38, `schedule_fixtures` true. Niente `number_rounds`, niente `extra_league_games`. Calendario sabato 22 agosto 2000 – sabato 8 maggio 2001, 15:00. Prima data di fixture: sabato 2 settembre 2000. Non spostare agosto e settembre. Non scrivere la data di inizio campionato nell'XML: il mese di avvio lo sceglie il gioco.

Fase `leag` indice 0: `top_team_are_champions` false. Fase `plyf` indice 1: playoff delle prime 4, fuori dalle 38 date. Non fondere le date playoff nelle 38. Non ricostruire la vecchia coppa ufficiale a 6 squadre.

La Juventus di questa lista non è la Juventus vera. Il club 1895563163592103688 era Murcia B / Juventus B, poi rinominato. Il suo large squadra è 1895563163592651781. La divisione scritta su quel club (proprietà 1130657385) è già 43344138. Sulla stessa id ci sono due rename in conflitto: nome lungo "Juventus" (prima "Murcia B") e nome corto "Juventus Under 20" (prima "Juventus B"). La Juventus vera, quella con le schede Prima squadra / Juventus Next Gen / Juventus U20 / Juventus U18, è un altro club. La sua Under 20 di gioco sta nella Primavera 2 di base (43344139). Per metterla nel campionato da 20 serve l'ID unico di quella scheda, letto nell'editor. Non inventarlo. Non puntare tutte le Under 20 italiane su 43344138.

Milan club large 217882971371815268, club low 2000240996, team DBID 2000778271, team large 217882971372352543.

## Nomi delle fasi

`stgn`, fourCC unsigned 1937010285.

| intero | a schermo |
|---|---|
| 6 | Primo turno |
| 7 | Secondo turno |
| 17 | Quarti di finale |
| 18 | Semifinale |
| 20 | Finale |
| 21 | nome fase playoff della Serie B. Si vede Playoff, non è testo libero |
| 28 | turno preliminare |
| 149 / 150 / 151 | turni di qualificazione Youth League. 150 è "2° turno qualificazione", 151 è "3° turno". Il turno 3 usa anche large stgn 614180323471, DBID 143, con main_stage_name 151 |
| 164 / 165 | nomi già nel file per i turni della coppa U18 |

Non si può scrivere "Semifinali playoff" come testo: servirebbe un DBID di nome fase che non abbiamo. Non rinominare gli stgn globali 18 e 20.

Il playoff della Serie B (`prpl`) usa insieme `<integer id="stage_name" value="18"/>` e `<integer id="main_stage_name" value="18"/>` sulla data. Un `<record id="stage_name">` annidato senza `main_stage_name` sulla data lascia la partita intitolata col nome della competizione, cioè "Campionato Primavera". I turni playoff della Primavera sono stati messi nella forma intera della Serie B. Semifinale: stage_name 18 e main_stage_name 18, sabato 15 maggio 2001, 4 squadre / 2 partite, accoppiamento 1-4 e 2-3. Finale: stage_name 20 e main_stage_name 20, sabato 22 maggio 2001, 2 squadre / 1 partita, campo neutro. La fase playoff ha stage_name 21. Le date fixture di main_stage_name 18 e 20 sono state spostate su quei sabati. La data della fase 21 è rimasta sabato 26 maggio. Non è ancora confermato in una carriera nuova.

## Scudetto e le tre C

`fate_actions` con "winner" e senza `stage_name` segnava campione ogni turno dei playoff: i due vincitori di semifinale più il primo del girone, se `top_team_are_champions` era true. Sono le tre C.

Ora: solo la finale (stage_name 20) scrive champions, sia sulla fase "0" sia sulla fase "1" (quella che legge `use_stage_for_champions`). Il perdente della finale e i perdenti delle semifinali hanno `new_fate` none. `stage_finished_actions`: `add_history_record`, indice 1, `store_league_history` true, `use_stage_for_champions` 1. Lo scudetto è del vincitore dei playoff. Il primo della regular season non prende il trofeo se non vince anche il playoff. Non è ancora confermato in una carriera nuova. Gli screenshot del 21 settembre 2030 sono la carriera vecchia.

## Indice delle regole rosa

La lista che le competizioni indicizzano è quella con i nomi, non i 21 record segnaposto vuoti. Indice da 0: 0 coppa, 1 Serie A, 2 Serie B, 3 normale, 4 U18, 5 Serie C, 6 Serie C2, 7 Under 20 (5 / 1 fuori quota), 8 Under 20 (5/0), 9 Under 20 (3/0), 10 Under 20 (3/1), 11–20 dieci record vuoti, 21 e 22 due record Serie D senza nome, 23 Youth League U19 (`over_19` `less_than` 1), 24 Viareggio U18 (`over_18` `less_than` 1). Gli indici 23 e 24 sono validi. Non inserire regole in mezzo alla lista. Primavera 43344138 resta indice 7. Viareggio è indice 24. Youth League resta indice 23. Il padre Serie D usa il 21.

## Date

L'anno 2000 nel template è il primo anno solare della stagione. L'anno 2001 è il secondo (marzo e maggio 2027 se la stagione è 2026/27). Per una data nel secondo anno serve `date_range` `end_year_offset` 1. Nel file non esiste `start_year_offset` 1.

Il gioco prende il giorno della settimana del template nella settimana di quel giorno del mese. "Lunedì 23 ottobre 2000" nel 2026 cade lunedì 19 ottobre. Nel file non c'è un giorno 19 in ottobre. "Lunedì 24 agosto 2000": il 24 agosto 2000 era giovedì, nel 2026 il lunedì di quella settimana è il 24 agosto 2026. Il 9 marzo 2027 è martedì, il 23 marzo 2027 è martedì, il 1 marzo 2027 è lunedì. Il 19 luglio 2026 è domenica.

Una competizione la cui finestra parte a luglio (offset 0) ma il cui setup è a febbraio o marzo dell'anno 2001 viene annullata il 1 luglio del primo anno. È successo al Viareggio: a schermo "non avrà luogo quest'anno" e "deve cominciare il 1/7/2026".

`dont_add_stage_if_not_enough_teams` salta la fase. Se in più `add_history_record_if_not_enough_teams` è true, il gioco scrive lo stesso un campione. È così che la Juventus Under 20 è finita vincitrice del Viareggio con 0 squadre e 0 partite.

## Errori dell'editor, in italiano

- "Nessuna squadra trovata per la fase 0" cancella tutta la competizione.
- "Non ci sono abbastanza squadre per creare il nuovo turno N, mancanti X": il turno è stato creato con un numero di squadre positivo e ne mancano X.
- "ha giocato più del numero massimo di partite nella fase N": il calendario di quella squadra supera il massimo della fase.
- "Il numero di giornate previste dalla fase numero 0 è 0, ma dovrebbe essere 38": manca `number_dates`.
- "è X, ma dovrebbe essere Y": X è il valore nelle nostre regole, Y è quello calcolato dall'editor.
- Una "Lista" in cima all'albero con 0 elementi è una lista vuota, non la regola squadre.
- Cambiare il tipo da u19/u20_division a "Serie nazionale" / division non cancella le fasi. 43344138 è già division. Non tornare indietro se non arriva un errore nuovo.
- Un crash duro il giorno del sorteggio, stando dentro il salvataggio, è un'altra cosa dal dialogo del test regole. La simulazione in background di quel giorno non crasha. Stare dentro il salvataggio il giorno della creazione sì. Dimostrato sul Viareggio. Con il Viareggio `comp_inactive` true si è arrivati al 2030. Senza il file `test.fmf` il gioco arriva al 2040. Il crash seguiva la data di setup del Viareggio. Dopo le modifiche alle straniere il crash si è spostato al 19 ottobre, il giorno del sorteggio, ed è rimasto anche dopo il passaggio da `random_draw` a `seeded_draw`. Ipotesi forte: sorteggiare una riserva straniera che è in un campionato non finito manda in crash. `ignore_unfinished` true evita il crash del sorteggio ma può riempire il tabellone di oggetti giovanili vuoti. Le `get_specific_team` delle affiliate che già giocano la Primavera non crashano il sorteggio.

Il log di gioco `comp errors.txt` ha solo la riga della Egyptian League Cup. Non è un dump di crash. Il log dell'editor è da 76 MB e non dimostra il crash in gioco.

## Youth League, stato attuale

26 squadre, fase campionato pari. Conteggio 2026/27 usato, compresi i due European Performance Spot: Inghilterra 5, Spagna 5, Germania 4, Italia 4, Francia 3, Olanda 2, Portogallo 2, Belgio 1. Sono le migliori per reputazione, non club nominati. `next_lower_team` non deve salire alle squadre B. `ignore_teams_in_unfinished_division` false è obbligatorio per City, Liverpool, Arsenal, Chelsea, United. Il miscuglio Under 18 / Under 19 / Under 20 è voluto. Non toccarlo.

Italia: percorso lega YL = `get_best_division_teams` su 43344138, senza `desc_reputation`, `maximum_number_teams_overall` 4, `team_pool` delle 20 `get_specific_team` (prime 4 / esito playoff-classifica). Stesso pool sulla lista di competizione (max 4). Percorso eliminazione/campioni Italia = stesso selettore con max 1 (quinta libera dopo le top 4 già in fase 0); niente `get_last_winner` Primavera su quel posto. Stessa squadra, non il club padre. Il posto non va a un'altra nazione. Non riaccendere l'helper `eur_u19_champs_league`: crea anche la nazionale Under 20 fittizia e contiene la regola ufficiale "la federazione successiva prende il posto vuoto". La Storia salva i club maggiori, quindi quando conta entra il club maggiore, non l'Under 18. `league_cup` fa giocare il club della lista.

Le straniere del percorso campionato restano `get_best_reserve_teams` `reserve_type_1` 18, `next_lower_team`, `ignore_teams_in_unfinished_division` false. Nazione ospitante: Svizzera 798, large 3427383903006, data di scelta 1 gennaio. Non cambiarla. `comp_dependencies` e requisito della fase campionato: competizione 1301394, fase "2", `only_require_stage_setup` true. Prima partita di 1301394: 8 settembre 2026. Prima di 1301396: 16 settembre 2026. La Youth League non ha un `setup_date` proprio. Non aggiungerne uno. `season_update_day` del record: 13 giugno. Prima data fixture: giovedì 31 agosto 2000. `date_range` da giugno a giugno, `end_year_offset` 1. `fixture_rules_index` 23. `number_rounds` 0. `index_1` 0. `is_league_fixtures` false. Non registrare le affiliate in Squadre registrate: ha già crashato e deve restare tolto.

Calendario: `custom_fixture_plan` con 8 record, `t001`–`t026`. `league_rules` `allow_random_team_order_for_custom_fixture_plan, allow_random_row_order_for_custom_fixture_plan`. `extra_league_games` fase 0: minimum 8, maximum 8. Prima erano 6 e 6, e il piano aveva 6 giri: per questo ogni squadra giocava 6 partite. 26 × 8 = 104, pari. Non aggiungere un nono giro.

Metodo del cerchio, lo stesso dei primi 6 giri già nel file. Vettore t[0..25] = 1..26. Ogni girone accoppia t[i] con t[25-i] per i da 0 a 12. I gironi dispari (indice 0, 2, 4…) hanno casa a sinistra. I pari scambiano. Poi si ruota: ultimo = t[25], si sposta t[25] verso t[2], t[1] diventa l'ultimo, t[0] resta 1. Il girone 6 del file ha t001 = -21. Il girone 7 inizia t001 = 20 / t020 = -1. Il girone 8 inizia t019 = 1 / t001 = -19 e finisce t007 = 6 / t006 = -7. Il valore positivo è l'avversario, il segno meno è il ritorno. L'id `t00N` è la squadra N.

Turno 1 del percorso campioni, stgn 149: 20 squadre, 10 partite, 2 gambe, `number_extra_teams` 20, come UEFA. Date: mar 19/9 e mar 3/10/2000 (allineate a MD1/MD2 lega).

Turno 2, stgn 150: 40 squadre, 20 partite, 2 gambe, `number_extra_teams` 30 (10 dal turno 1 + 30 nuove), come UEFA. Date: mar 24/10 e mar 7/11/2000 (MD3/MD4).

Turno 3, main_stage_name 151: 20 squadre, 10 partite, 2 gambe, extra 0. Dieci vincitori verso gli ottavi (formato UEFA). Date: mar 28/11 e mar 12/12/2000 (dopo MD5; ritorno dopo MD6 del 6/12). Non riportare il 3° turno a novembre: finiva prima della lega e gli ottavi non trovavano le 32.

Fase a eliminazione (indice 2) UEFA: 32 = `get_league_stage_teams` fase 0 pos 0-21 (22) + `get_qualified_teams` dal 3° turno (stgn 143 / DBID 143, max 10, `same_seeding` 3). `number_extra_teams` 10 sul R32. Percorso campioni: `only_require_stage_setup` sulla fase 0; `fate_actions` sul vincitore del 3° turno = `qualification` verso fase `2` / ottavi (`2000547676`) con `seeding` 3 (senza `stage` 2 in gioco non risultava nessuna qualificazione). `dont_add` false. Sorteggio ottavi ven 12/1/2001; partita mer 7/2/2001. `add_history` false, min=max 32. Accoppiamenti: 1-6 vs 17-22; 10 campioni in casa vs 7-16. Non cambiare `fixture_rules_index` 23. Verifica può ancora segnalare le 32 vuote a controllo regole; prova reale: carriera nuova, dopo il 3° turno i vincitori devono risultare qualificati agli ottavi. La Panoramica vuota con la striscia partite è la panoramica ufficiale di `league_cup`. La classifica sta sotto Fasi o nel club.

Undici nazioni successive hanno massimo 2 sul ripiego riserve: Turchia 799, Cechia 763, Scozia 793, Austria 755, Svizzera 798, Grecia 772, Norvegia 786, Danimarca 764, Croazia 781, Serbia 802, Ucraina 800. Dieci hanno massimo 1: Polonia 787, Israele 775, Svezia 797, Romania 790, Bulgaria 760, Slovacchia 794, Ungheria 773, Slovenia 795, Finlandia 768, Irlanda 789. L'Irlanda è 789, non l'Irlanda del Nord 785. La Slovacchia è 794, non la Cecoslovacchia 575. Questo doppio conteggio serviva solo a chiudere il buco del test regole da 32 e non è la regola ufficiale di un solo campione. La somma dei massimi riserve è circa 32 più 1 dell'Italia. Il turno 1 ne consuma 8, ne restano circa 24 per il turno 2.

## Viareggio, stato attuale

Competizione 43131832, large 185249807899698104, file `coppa_internazionale`, type cup, `comp_inactive` false, `fixture_rules_index` 24, `discipline_index` 2. Nomi: lungo "Torneo di Viareggio", corto "Viareggio", tre lettere VIA. `date_range` agosto–ottobre, offset 0. Setup lunedì 24 agosto 2000. Non rimettere il setup a febbraio, marzo o luglio. Non disattivare la coppa.

Fase 0 id `grou`, type group: `number_rounds` 1, `number_groups` 4, `group_rules` `use_reputation`, `group_name_type` letters, `group_data` vuoto, `store_results` false, `top_team_are_champions` false. Calendario sabato 2 settembre – sabato 23 settembre 2000, sabato 15:00, `number_dates` 3. Minimo 3 squadre per girone, massimo 4. Minimo competizione 12, massimo 16. Niente `dont_add` sul girone. `top_playoff` 2 posti, fase 1, stgn 17: le prime 2 di ogni girone vanno ai quarti.

Squadre: `get_best_division_teams` della competizione 43344143, `reserve_type` 12, `no_fallback`, `ignore_unfinished` false, massimo 8. Poi `get_best_reserve_teams` tipo 12, `no_fallback`, `ignore_unfinished` true, massimo 2 ciascuna: Inghilterra 765, Spagna 796, Germania 771, Francia 769. Previste 8+8=16. Nessuna `get_specific_team`. Nessuna Juventus Under 20 in lista. Non rimettere `get_best_reserve_teams` con `ignore_unfinished` false: è il sorteggio che crasha. Le straniere possono tornare come `get_specific_team` solo se viene fornito l'ID unico. Non inventarlo. Non incollare la formula Youth League da 36 o da 26 su questa coppa. Non costringerla alle 20 della Primavera.

Fase 1, coppa, 8 squadre, da `get_qualified_teams` fase 0 stgn 17. Quarti stgn 17: 8/4, extra 8, sorteggio il giorno del setup, regole `pen`, main_stage_name 17, sabato 7 ottobre 2000. Semi stgn 18: 4/2, `pen`, main_stage_name 18, sabato 14 ottobre. Finale stgn 20: 2/1, supplementari e rigori, campo neutro, main_stage_name 20, sabato 21 ottobre. `fate_actions` vuoto. `dont_add` true, `add_history_record_if_not_enough_teams` false, minimo 4, massimo 8. Niente `next_round_for_winner`.

Non esiste nel progetto un export del Torneo di Tolone a 3 gironi. La versione che funzionava con "solo il tipo di trofeo cambiato" è la competizione base, senza override di fasi. `Original - funzionante.xml` non ha il tag `coppa_internazionale`. Il blocco di `Original.xml` è una coppa a 26 da un turno solo e va lasciato dov'è. I 4 gironi attuali sono il modello ufficiale a `group_data` vuoto (`use_reputation`, un girone, prime 2 qualificate) più la coppa. Gli id figli 43344150–52 appartengono al campionato U18 e non si riusano. Il file `C:\Users\matte\Downloads\FM27_Viareggio_U18.xml` è la versione vecchia a 6 gironi da 24, con l'Italia di nuovo in ricerca riserve e setup giovedì 15 febbraio 2001. Non caricarlo: sovrascrive i 4 gironi.

Il conteggio onesto è 4 gironi, da 12 a 16 squadre. Non 24 e non 8 italiane sole.

## Coppa Primavera, non toccarla se non arriva un errore

43344160. Setup mercoledì 29 luglio 2000. Finestra luglio–maggio. Le regole squadra non sono state riscritte come lista sorgente: `get_division_teams` su 43344138 (seeding 4), `get_league_stage_teams` su 43344138 fase "2" con reserve_type 18 no_fallback (seeding 0), `get_stage_teams` della 43344139 inattiva fase "2" (seeding 1). La fase 2 di 43344138 non esiste (campionato 0, playoff 1), quindi gli ingressi tardivi del seeding 0 non trovano nulla.

Turno stgn 28: 8 squadre / 4 partite / extra 8, sorteggio giovedì 31 agosto, partita mercoledì 20 settembre. Stgn 6: 16 / 8 / extra 12, `random_draw`, un giorno dopo lo stgn 28, mercoledì 27 settembre. Gli stgn 7 e 8 di questa coppa sono stati cancellati. Quarti stgn 17: 8/4/extra 0, `seeded_draw`, `clear_yellow_cards`, dal precedente stgn 6, mercoledì 6 dicembre 2000. Semi stgn 18: 4/2/extra 0, una gara, mercoledì 17 gennaio 2001. Finale stgn 20: 2/1/extra 0, `number_legs` 2, andata mercoledì 11 aprile 2001, ritorno sabato 14 aprile 2001, gol in trasferta sulla `date_2` (unsigned 1684108338). La fase ha ancora `reverse_teams` true, minimo 2, massimo 42, `fixture_rules_index` 8. Quando si modifica il sorteggio del Viareggio non si cambia il `random_draw` di questa coppa.

## Nazioni

Italia 776 large 3332894622472. Inghilterra 765 large 3285649982205. Belgio 757 large 3251290243829. Germania 771 large 3311419785987. Spagna 796 large 3418793968412. Francia 769 large 3302829851393. Portogallo 788 large 3384434230036. Olanda 784 large 3367254360848. Serbia 802 large 3444563772194. Svizzera 798 large 3427383903006. Albania 752 large 3229815407344. Ghana 21 large 90194313237. Brasile 1651 large 7090991007347. Burkina Faso 9 large 38654705673. Nigeria 38 large 163208757286. USA 390 large 1675037245830. Costa d'Avorio 24 large 103079215128. Senegal 41 large 176093659177. Uruguay 1657 large 7116760811129. Argentina 1649 large 7082401072753.

`season_update_day` della nazione: giorno 30, mese giugno. `start_date` nell'intestazione regole: 13 agosto 2022. `early_preseason`: 4 luglio 2022. Non cambiare il giorno di aggiornamento stagione.

## Cosa non fare

- Non azzerare la retrocessione della Serie D e non spostare i livelli A–D.
- Non fondere `No_2024_format_V2.xml`. Non ripristinare i cinque record di iscrizione Youth League.
- Non modificare la Libertadores Sub-20 per club europei.
- Non copiare i 559 `db_changes` di `Worldwide Champions League.xml`. Le fasi stanno nel record `files/comp`.
- Non caricare file FM26 o FM22 dentro FM27.
- Non copiare la coppa di Serie D dentro `test.xml` e non sovrascrivere `original.xml` con l'attuale `test.xml`.
- Non usare `-shl 32` in PowerShell. Il large simmetrico è `[int64]DBID * [int64]4294967297` solo quando i bit alti sono uguali ai bassi.
- Non concatenare stringhe con `@()` e `+`. Per costruire XML usare uno StringBuilder. `List[string].AddRange` fallisce su un `Object[]`: aggiungere in un ciclo.
- Gli here-string tolgono l'a capo prima della chiusura. Normalizzare i fine riga e controllare che il tag file sia ancora sulla sua riga, indentato. È già successo che `<list id="teams"><record>` e `</record><string id="file">` finissero sulla stessa riga, e che il tag `coppa_internazionale` perdesse i tre tab.
- Non dichiarare risolto un bug che non è stato visto in una carriera nuova. Il test regole dell'editor non è la spunta Verificato se non l'ha messa l'editor.
