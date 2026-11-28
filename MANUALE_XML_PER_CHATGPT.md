# Manuale XML — Italian Youth Revolution (FM27 → futuri)

Questo file è il contesto operativo per un’IA che deve scrivere o portare l’XML delle regole. Non è la guida ufficiale SI. I fatti qui sono verificati su questo progetto; se una guida generica contraddice questo file, vince questo file.

Autore progetto: **Matt7046**. Non inventare DBID, unique ID, large, nazioni o club: leggerli dall’editor o da questo manuale.

---

## 0. Obiettivo del progetto (invariante tra versioni)

Rendere giocabili / coerenti in Italia:

1. Campionato Primavera (U20 affiliate, 20 squadre + playoff)
2. Torneo di Viareggio (invito U18)
3. UEFA Youth League con le Under 20 / affiliate, **percorso campioni incluso** (stage `chrt` nella stessa competizione)

Tutto il resto (piramide A–D, Coppa Primavera, helper vanilla non usati) va lasciato stabile se non c’è un errore nuovo.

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
| **Release (repo + gioco)** | `fm27-italian-youth-revolution\FM27 – Italian Youth Revolution - Playable U23 & U20 Leagues.xml` |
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

**Nota storica FM27:** esiste ancora un oggetto COPY `uyl_domestic` (DBID `2000590564`) nel file release, ma è **`comp_inactive` true** e **non** alimenta gli ottavi. Il percorso campioni attivo è lo stage `chrt` dentro `youth_league`. Non riattivare Domestic né rifare lo split cross-comp.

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

Menu affiliazione (enum da 1): 1 Normale … 4 Squadra B, 5 Squadra C, … — **non esiste** tipo “Under 20”. Tipo 18 su affiliazione è invalido.

- `reserve_type` **18** = modello Under 20  
- `reserve_type` **12** = modello Under 18 (`ita_u18_0` / 43344143)

Inter: prima squadra tipo 4 in Serie C; Under 20 giocabile = tipo **5** Squadra C sul club dedicato. Non rimettere a tipo 4. Affiliate: `cpsd` true fuori da `olvl`.

Nazione: `reserve_teams` = `create_u20s, create_u18s`; `u20_team_type` = `first_youth_team_disabled`. `league_comps` vuoto → Under 20 di gioco restano su Primavera 2 (`43344139`). Non puntare `league_comps` su `43344138` (entrerebbero tutte).

---

## 9. Tabella competizioni (FM27 — rivalidare ID su FM futuri)

| Cosa | DBID | Unique / large | File | Note |
|---|---|---|---|---|
| Campionato Primavera giocato | 43344138 | 186161655226654986 | ita_u20_0 | division, liv. 4, fixture_rules_index 7 |
| Primavera 2 (gioco) | 43344139 | 186161659521622283 | ita_u20_1 | **inattiva**; Tdvi Under 20 di gioco |
| Campionato U18 (partite) | 43344143 | (simmetrico) | ita_u18_0 | u18_division, idx 4, reserve 12; in gioco “U17” |
| Youth League | 214404 | 920858168345988 | youth_league | league_cup; `leag`+`chrt`+`cup`; 26 + percorso campioni + knockout |
| YL Domestic (residuo) | 2000590564 | 1423832706310903524 | uyl_domestic | **comp_inactive true** — non usare come feeder |
| Torneo di Viareggio | 43131832 | 185249807899698104 | coppa_internazionale | cup; fixture_rules_index 24 |
| Coppa Primavera | 43344160 | 186161749715935520 | ita_u20_cup | non toccare senza errore nuovo |
| Supercoppa U20 | 43344161 | | ita_u20_super_cup | |
| Coppa Italia | 1301412 | | ita_cup | |
| Coppa Italia Serie C | 1301413 | | ita_c_cup | |
| Coppa Serie D | 43163373 | 185385275463212781 | | non riscrivere |

Ancore sicure per script: tag `youth_league`, `coppa_internazionale`, stage id `chrt`. **Mai** il primo `IndexOf` di `43131832` nel file (rompe l’XML).

Oggetti da non confondere: shell u20 / rename sbagliati con stesso low DBID e high diversi — sono oggetti diversi.

---

## 10. Youth League — versione definitiva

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
- `league_cup` fa giocare il club della lista.
- Calendario: 6 MD mercoledì, `extra_league_games` 6/6.
- `fixture_rules_index` 23. Nazione ospitante Svizzera 798. Dipendenza UCL `1301394`.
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

### Domestic residuo

Oggetto `uyl_domestic` / DBID `2000590564` può restare nel file (COPY + rename storici) ma **`comp_inactive` true**. Non dipende da esso il riempimento degli R32. Non rimetterlo attivo “per prova”.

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

Campionato: 20 squadre, A/R, 38 date, sab 22/8/2000–8/5/2001. Fase `leag` 0: `top_team_are_champions` false. Playoff `plyf` 1: top 4; scudetto solo finale stgn **20** (semifinali 18). Non fondere date playoff nelle 38.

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

0 coppa, 1 A, 2 B, 3 normale, 4 U18, 5 C, 6 C2, 7–10 varianti U20, 11–20 vuoti, 21–22 Serie D, **23 YL**, **24 Viareggio**. Non inserire in mezzo. Primavera resta 7.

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
- Non riattivare `uyl_domestic` né rifare lo split Domestic → YL cross-comp.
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
