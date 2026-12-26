# FM27 Italian Youth Revolution 0.96.0

[Banca dati e loghi / Database and badges](https://github.com/Matt7046/fm27-italian-youth-revolution/releases/tag/V.0.96.0) · [Colors Dev](https://colorsdev.tech/fm27-italian-youth-revolution/) · [Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3847441908)

## Italiano

La leva italiana si sposta a luglio. La versione aggiorna gli staff delle Under 23, Under 20, Under 18 giocabili e della Serie D. I tecnici presenti nel database vengono riassegnati alle affiliate di competenza. I posti scoperti sono completati con profili di FM e profili fittizi, oltre agli incarichi reali che abbiamo potuto verificare.

Restano giocabili le tre sezioni Under 18 A/B e le quattro della Serie C. La San Marino Academy Under 18 fa classifica in Serie C ed è esclusa dalle finali. Le italiane entrano in UEFA Youth League con le affiliate Under 20 e il Viareggio usa le Under 18. Le seconde squadre promosse in B conservano una sola Under 18 per società madre.

Per giocare, copia un solo FMF in `Documenti/Sports Interactive/Football Manager 27/editor data`, conservando il prefisso `096`. Avvia una carriera nuova e carica l’Italia fino all’Under 18 Serie C. Se usi Passion4FM, verifica che sia dopo Italian Youth Revolution. Il pacchetto completo contiene l’XML per l’Editor e gli stemmi facoltativi per 52 Under 20 e 40 Under 18.

[Youth Intake Live 0.17.0](https://colorsdev.tech/fm27-youth-intake-live/) è un download separato e facoltativo per Windows x64. Il 30 luglio unisce i passaggi fuori età, l’assegnazione della nuova leva e il controllo portieri. La revisione dei contratti parte dal primo salvataggio utile dal 1° giugno, compresi gli autosalvataggi di FM.

## English

The Italian youth intake moves to July. This release updates staff at playable U23, U20 and U18 clubs as well as Serie D. Existing FM staff are assigned to their appropriate youth teams. Remaining vacancies are filled with verified real appointments where available, existing FM profiles and fictional staff.

The three U18 Serie A/B groups and four U18 Serie C groups are playable. San Marino Academy U18 counts in the Serie C standings and sits out the finals. Italian clubs enter the UEFA Youth League with their U20 affiliates and the Viareggio tournament uses the U18s. A second team promoted to Serie B keeps one U18 side per parent club.

Copy one FMF into `Documents/Sports Interactive/Football Manager 27/editor data` and keep the `096` filename prefix. Start a new career with Italy playable down to Under 18 Serie C. If using Passion4FM, check that it loads after Italian Youth Revolution. The full ZIP contains the Editor XML and optional badges for 52 U20 and 40 U18 teams.

[Youth Intake Live 0.17.0](https://colorsdev.tech/fm27-youth-intake-live/) is a separate, optional Windows x64 download. On 30 July it combines age-group moves, intake routing and goalkeeper checks. Contract reviews start with the first eligible save from 1 June, including regular FM autosaves.

[Report e rose / Ten-season results and squad sizes](https://colorsdev.tech/fm27-italian-youth-revolution/#collaudo)

[Manuale XML italiano](MANUALE_XML_PER_CHATGPT.md) · [English XML manual](MANUALE_XML_PER_CHATGPT_EN.md)

## Canonical file

**`FM27 – Italian Youth Revolution  Playable U23, U20 & U18 League.xml`**

This is the only rules file to edit and load. Do not recreate `test.xml` for ongoing work.

The FMF in Workshop and the XML above contain the 0.96.0 rules. Use the FMF for play. The XML is the editable source.

## Previous updates

Fix89 restores the original reputation of
37 matching U20 clubs. Fix91 gives 40 U18 clubs differentiated reputations
from 1040 to 1500, below the corresponding U20 clubs where paired; Inter U20
is 1950 and Inter U18 is 1500. Fix90 passed the Editor's 7/7
competition check on 19 December 2026 and combines the Italian and
Spanish advanced rules. In the author's game test, Spanish clubs use their
U19 teams without an extra fictional U18; Viareggio no longer selects Spanish
U18 teams. Fix92 contains 41 advanced rule records and 9,090 database
changes. Viareggio now selects the eight highest-reputation Allievi clubs
instead of eight fixed teams. Fix88 directly registers the created Juventus Under 20
and Milan Under 20 teams in the Premier Division International Cup U21.
The discontinued Allievi Super Cup is inactive; its historical results remain.
Start a new career to apply the database changes.

Fix87 updated the historical results of Primavera 1, Primavera Super Cup,
Allievi A/B, Allievi Super Cup and Viareggio to reference the created U20
or U18 clubs. Its Allievi Super Cup selector is historical because that
competition is inactive in Fix88. The Champions League first-match date was
also adjusted in Fix87.
See the [release notes](RELEASE_NOTES.md).

Earlier
`Pubblica_FM27_Fix*.bat` scripts, their VDF manifest and local save dumps were
archived outside this repository. Prepare a new upload manifest only after a
changed XML passes Editor verification. Test the new FMF in a new career.

## Install 0.96.0 · Load order and logos

1. Download the [full package](https://github.com/Matt7046/fm27-italian-youth-revolution/releases/download/V.0.96.0/FM27-Italian-Youth-Revolution-V.0.96.0-package.zip) or the standalone FMF. Copy one FMF to `Documents\Sports Interactive\Football Manager 27\editor data\`. Keep the `096` prefix. The XML is for editing.
2. For the optional badges, copy the folders inside [Graphics](Graphics) to `graphics\logos\` in the same FM27 user folder. Replace any previous U18 and U20 configuration files and restart FM27 completely.
3. Enable one copy of Italian Youth Revolution and load Italy through Under 18 Serie C in a new career. FM may show the internal title without the filename prefix. Check that `FM27 – Italian Youth Revolution` appears before `FM27 NextGen Wonderkids Database by Passion4FM` if you use both. Disable any other copy, including an older [Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3847441908) version.

**Italiano.** Copia un solo FMF da `Workshop` in `Documenti\Sports Interactive\Football Manager 27\editor data\`. Il gioco può mostrare il titolo interno senza prefisso. Mantieni il prefisso `096` nel nome del file e copia le cartelle di `Graphics` in `graphics\logos\`. Sostituisci i precedenti `config.xml` U18 e U20, chiudi completamente FM27 e riaprilo. Quando crei la carriera controlla che la mod preceda Passion4FM, se lo usi. Attiva una sola copia della mod.

### One badge pack with or without Passion4FM

The [youth badge ZIP](https://github.com/Matt7046/fm27-italian-youth-revolution/releases/download/V.0.96.0/FM27-Italian-Youth-Revolution-V.0.96.0-logos.zip) includes 40 U18 and 52 U20 badges. The full package also includes [Viareggio and Youth League logos](Graphics/Italian%20Youth%20Revolution%20-%20Loghi%20Competizioni) for IDs `2000590545` and `2000590546`. Both downloads use the same youth IDs.

**Existing careers.** File order affects new careers. Check Inter U20 and U18 before changing graphics in an older save.

| Inter U20 | Inter U18 | Graphics for this save |
|---|---|---|
| `2000778270` | `2000778299` | Standard 0.96.0 pack |
| `2000778272` | `2000778301` | Keep the [legacy +2 configuration](LogoConfigs/Passion4FM-ID-plus-2) |

**Carriere esistenti.** Il pacchetto standard funziona con o senza Passion4FM quando gli ID coincidono con la prima riga. Se la tua partita usa gli ID della seconda riga, conserva i vecchi file +2. Altri database possono produrre ID diversi. Cambiare l’ordine dei file non modifica gli ID già salvati.

Club badges come from [FMG Vapour Logos](https://footballmanagergraphics.com/files/category/187-fmg-vapour-logos/).

## Baseline

- Primavera 1 (`43344138`): type `division` (selectable affiliates)
- Primavera 2: 2×16 groups, promotion min/max **3** (aligned with P1 relegations)
- Primavera league history on the U20 affiliate; Youth League / Viareggio on the senior club

## Repo

https://github.com/Matt7046/fm27-italian-youth-revolution

## Archivio / Archive

[0.95.0 · YIL 0.16.1 · Italiano](COLLAUDO-095-2026-2036.md) · [0.95.0 · YIL 0.16.1 · English](TEST-095-2026-2036.md) · [0.94.0 · YIL 0.16.0](TEST-2026-2031.md) · [YIL 0.15.0 · English](TEST-10-SEASONS.md) · [YIL 0.15.0 · Italiano](COLLAUDO-10-STAGIONI.md)
