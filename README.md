# Italian Youth Revolution 1.00.0

[Banca dati e loghi / Database and badges](https://github.com/Matt7046/fm27-italian-youth-revolution/releases/tag/V.1.00.0) · [Colors Dev](https://colorsdev.tech/fm27-italian-youth-revolution/) · [Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3847441908)

## Italiano

In Football Manager 27 diventano giocabili le categorie Under 23, Primavera e Under 18 italiane fino all’Under 18 Serie C. Quando una Under 23 sale in Serie B, il suo posto conta nel campionato senior. I gironi Under 18 A/B mantengono una sola affiliata per ognuna delle società con la prima squadra in Serie A o B.

Il Torneo Amichevole Estivo Primavera comincia il 30 luglio e si gioca in cinque giornate. Il calendario è distanziato dalla Coppa Italia Primavera. Le società italiane del percorso Champions portano le proprie Under 20 alla Youth League. Nei club interessati di dodici federazioni sono state predisposte le squadre giovanili interne utilizzando i campionati già presenti nel database di FM. Gli staff giovanili includono tecnici riassegnati dal gioco, incarichi reali verificati e profili fittizi dove mancava una figura.

Mantieni il prefisso `100` nel nome dell’FMF. Avvia una nuova carriera con un solo FMF e carica l’Italia fino all’Under 18 Serie C. Il pacchetto completo include l’XML per l’Editor e gli stemmi facoltativi per 52 Under 20 e 40 Under 18. [Youth Intake Live 0.18.0](https://colorsdev.tech/fm27-youth-intake-live/) è un download facoltativo per Windows x64.

## English

Italian U23, Primavera and U18 competitions are playable in Football Manager 27 down to Under 18 Serie C. When a U23 club reaches Serie B, it takes a senior league slot. The U18 A/B groups retain one affiliate for every club with its first team in Serie A or Serie B.

The Primavera summer friendly tournament opens on 30 July and runs for five matchdays. Its schedule leaves room before the Coppa Italia Primavera. Italian clubs in the Champions League path enter their U20 teams in the Youth League. The database adds internal youth teams to selected clubs across twelve federations using existing FM competitions. Youth staffing combines reassigned FM staff, verified real appointments and fictional staff for remaining vacancies.

Keep the `100` filename prefix. Start a new career with one FMF enabled and load Italy through Under 18 Serie C. The full download includes the Editor XML and optional badges for 52 U20 and 40 U18 teams. [Youth Intake Live 0.18.0](https://colorsdev.tech/fm27-youth-intake-live/) is a separate, optional download for Windows x64.

[Collaudo ventennale](COLLAUDO-100-2026-2046.md) · [Twenty-season test](TEST-100-2026-2046.md)

[Manuale XML italiano](MANUALE_XML_PER_CHATGPT.md) · [English XML manual](MANUALE_XML_PER_CHATGPT_EN.md)

## Canonical file

**`FM27 – Italian Youth Revolution  Playable U23, U20 & U18 League.xml`**

This is the only rules file to edit and load. Do not recreate `test.xml` for ongoing work.

The FMF in Workshop and the XML above contain the 1.00.0 rules. Use the FMF for play. The XML is the editable source.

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

## Install 1.00.0 · Load order and logos

1. Download the [full package](https://github.com/Matt7046/fm27-italian-youth-revolution/releases/download/V.1.00.0/FM27-Italian-Youth-Revolution-V.1.00.0-package.zip) or the standalone FMF. Copy one FMF to `Documents\Sports Interactive\Football Manager 27\editor data\`. Keep the `100` prefix. The XML is for editing.
2. For the optional badges, copy the folders inside [Graphics](Graphics) to `graphics\logos\` in the same FM27 user folder. Replace any previous U18 and U20 configuration files and restart FM27 completely.
3. Enable one copy of Italian Youth Revolution and load Italy through Under 18 Serie C in a new career. FM may show the internal title without the filename prefix. Check that `FM27 – Italian Youth Revolution` appears before `FM27 NextGen Wonderkids Database by Passion4FM` if you use both. Disable any other copy, including an older [Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3847441908) version.

**Italiano.** Copia un solo FMF da `Workshop` in `Documenti\Sports Interactive\Football Manager 27\editor data\`. Il gioco può mostrare il titolo interno senza prefisso. Mantieni il prefisso `100` nel nome del file e copia le cartelle di `Graphics` in `graphics\logos\`. Sostituisci i precedenti `config.xml` U18 e U20, chiudi completamente FM27 e riaprilo. Quando crei la carriera controlla che la mod preceda Passion4FM, se lo usi. Attiva una sola copia della mod.

### One badge pack with or without Passion4FM

The [youth badge ZIP](https://github.com/Matt7046/fm27-italian-youth-revolution/releases/download/V.1.00.0/FM27-Italian-Youth-Revolution-V.1.00.0-logos.zip) includes 40 U18 and 52 U20 badges. The full package also includes [Viareggio and Youth League logos](Graphics/Italian%20Youth%20Revolution%20-%20Loghi%20Competizioni) for IDs `2000590545` and `2000590546`. Both downloads use the same youth IDs.

**Existing careers.** File order affects new careers. Check Inter U20 and U18 before changing graphics in an older save.

| Inter U20 | Inter U18 | Graphics for this save |
|---|---|---|
| `2000778270` | `2000778299` | Standard 1.00.0 pack |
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

[0.96.0 · Italiano](COLLAUDO-096-2026-2036.md) · [0.96.0 · English](TEST-096-2026-2036.md) · [0.95.0 · YIL 0.16.1 · Italiano](COLLAUDO-095-2026-2036.md) · [0.95.0 · YIL 0.16.1 · English](TEST-095-2026-2036.md) · [0.94.0 · YIL 0.16.0](TEST-2026-2031.md) · [YIL 0.15.0 · English](TEST-10-SEASONS.md) · [YIL 0.15.0 · Italiano](COLLAUDO-10-STAGIONI.md)
