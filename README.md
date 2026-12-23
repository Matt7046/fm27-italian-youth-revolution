# FM27 – Italian Youth Revolution · V.0.95.0

[GitHub downloads](https://github.com/Matt7046/fm27-italian-youth-revolution/releases/tag/V.0.95.0) · [Colors Dev](https://colorsdev.tech/fm27-italian-youth-revolution/#install) · [Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3847441908)

**2026–2036 · FM27 + YIL 0.16.1** · [Collaudo e rose](COLLAUDO-095-2026-2036.md) · [Ten-season results and squad sizes](TEST-095-2026-2036.md)

## Novità della 0.95.0

La V.0.95.0 introduce due campionati Under 18 giocabili. Le società di Serie A e B partecipano a tre gironi, quelle di Serie C a quattro. Se una Under 23 sale in Serie B, il suo club mantiene una sola Under 18 e i gironi si ridimensionano. La San Marino Academy partecipa alla classifica del torneo di C e resta esclusa dalle finali.

Il database collega 4.496 U18 e 4.495 U20 alle rispettive società madri. Le affiliate sono predisposte fino alla Terza Categoria per seguire le promozioni nel tempo. La Serie D resta l’ultimo livello senior giocabile. Le italiane al Viareggio partecipano con le U18 e le qualificate in Champions entrano in Youth League con le U20. L’XML contiene 134.471 modifiche.

Per giocare, avvia una nuova carriera con un solo FMF e carica l’Italia fino al Campionato Nazionale Under 18 Serie C. Se installi manualmente, mantieni il prefisso `095`. Attiva la mod prima di Passion4FM, se lo usi. Il pacchetto grafico facoltativo copre 52 U20 e 40 U18.

## What changed in 0.95.0

V.0.95.0 makes two Under 18 leagues playable. Serie A and B clubs play in three groups, while Serie C clubs play in four. When a U23 side reaches Serie B, its parent club keeps a single U18 team and the groups adjust in size. San Marino Academy counts in the Serie C standings and is excluded from the finals.

The database links 4,496 U18 and 4,495 U20 sides to their parent clubs. Affiliates are set up through Terza Categoria for future promotions. Serie D remains the lowest playable senior level. Italian clubs enter U18 teams in Viareggio and U20 teams in the Champions League path of the Youth League. The XML contains 134,471 changes.

Start a new career with one FMF enabled and load Italy through the Under 18 Serie C level. Keep the `095` prefix for manual installs. Load this mod before Passion4FM if you use both. The optional badge pack covers 52 U20 and 40 U18 teams.

Created by [Colors Dev, Matteo Santangelo's software studio](https://colorsdev.tech/). Explore the [Italian Youth Revolution project page on Colors Dev](https://colorsdev.tech/fm27-italian-youth-revolution/) for the mod overview, downloads and documentation.

**XML manuals for future Football Manager editions:** [English](MANUALE_XML_PER_CHATGPT_EN.md) · [Italiano](MANUALE_XML_PER_CHATGPT.md)

![Italian Youth Revolution – playable U23, U20 and U18](WorkshopMedia/Italian_Youth_Revolution_U23_U20_U18.jpg)

## Youth Intake Live 0.16.1 for Windows

[Youth Intake Live 0.16.1](https://github.com/Matt7046/fm27-youth-intake-live/releases/tag/v0.16.1) è facoltativo e separato per Windows x64. Il lettore ora riconosce i nuovi gironi e le promozioni delle U23. La revisione dei contratti parte dal primo salvataggio utile dal 1° giugno, anche automatico. Può chiedere svincoli nelle società CPU. Protegge il club che alleni, i prestiti e almeno tre portieri della prima squadra. Lo scambio di marzo per Inter, Milan, Atalanta e Juventus gestite dalla CPU impedisce temporaneamente alle U20 di prelevare dalle U18. Il 2 luglio il plugin gestisce i passaggi in 37 società. Conserva una copia indipendente, salva in locale e chiudi del tutto FM prima di preparare la carriera con il BAT.

The reader checks the three U18 A/B groups against senior Serie A and B clubs. Its contract scope includes Serie A–D, Primavera 1–2 and U18 A/B. It excludes the four U18 Serie C groups.

[Youth Intake Live](https://github.com/Matt7046/fm27-youth-intake-live) is an optional companion plugin. From 1 June, YIL checks the first eligible save, including autosaves. It can request releases after one documented season without a competitive club appearance. In Serie A–D first teams it also checks overage outfield players used only in their own youth teams and inactive goalkeepers against division-specific ability and potential thresholds. It protects at least three senior goalkeepers, current loans and your entire club. During the March swap affected U20s temporarily cannot call up U18 players. It places March intakes in the U18s at AI-managed Inter, Milan, Atalanta and Juventus. On 2 July it handles age-group moves at all 37 clubs, including yours. Players leaving the U20s join the U23s where available or the first team elsewhere.

[Download the plugin](https://github.com/Matt7046/fm27-youth-intake-live/releases/latest) · [Setup and limitations](https://colorsdev.tech/fm27-youth-intake-live/) · [Guida in italiano](https://github.com/Matt7046/fm27-youth-intake-live/blob/main/GUIDA-LOCALE.md)

Install [BepInEx 6 IL2CPP for Windows x64](https://builds.bepinex.dev/projects/bepinex_be/785/BepInEx-Unity.IL2CPP-win-x64-6.0.0-be.785+6abdba4.zip) first. Follow the [English instructions](https://github.com/Matt7046/fm27-youth-intake-live/blob/main/SETUP-EN.md) to enable the plugin on a separate local save.

## Canonical file

**`FM27 – Italian Youth Revolution  Playable U23, U20 & U18 League.xml`**

This is the only rules file to edit and load. Do not recreate `test.xml` for ongoing work.

The FMF in Workshop and the XML above contain the 0.95.0 rules. Use the FMF for play. The XML is the editable source.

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

## Install 0.95.0 · Load order and logos

1. Download the [full package](https://github.com/Matt7046/fm27-italian-youth-revolution/releases/download/V.0.95.0/FM27-Italian-Youth-Revolution-V.0.95.0-package.zip) or the standalone FMF. Copy one FMF to `Documents\Sports Interactive\Football Manager 27\editor data\`. Keep the `095` prefix. The XML is for editing.
2. For the optional badges, copy the folders inside [Graphics](Graphics) to `graphics\logos\` in the same FM27 user folder. Replace any previous U18 and U20 configuration files and restart FM27 completely.
3. Enable one copy of Italian Youth Revolution and load Italy through Under 18 Serie C in a new career. FM may show the internal title without the filename prefix. Check that `FM27 – Italian Youth Revolution` appears before `FM27 NextGen Wonderkids Database by Passion4FM` if you use both. Disable any other copy, including an older [Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3847441908) version.

**Italiano.** Copia un solo FMF da `Workshop` in `Documenti\Sports Interactive\Football Manager 27\editor data\`. Il gioco può mostrare il titolo interno senza prefisso. Mantieni il prefisso `095` nel nome del file e copia le cartelle di `Graphics` in `graphics\logos\`. Sostituisci i precedenti `config.xml` U18 e U20, chiudi completamente FM27 e riaprilo. Quando crei la carriera controlla che la mod preceda Passion4FM, se lo usi. Attiva una sola copia della mod.

### One badge pack with or without Passion4FM

The [youth badge ZIP](https://github.com/Matt7046/fm27-italian-youth-revolution/releases/download/V.0.95.0/FM27-Italian-Youth-Revolution-V.0.95.0-logos.zip) includes 40 U18 and 52 U20 badges. The full package also includes [Viareggio and Youth League logos](Graphics/Italian%20Youth%20Revolution%20-%20Loghi%20Competizioni) for IDs `2000590545` and `2000590546`. Both downloads use the same youth IDs.

**Existing careers.** File order affects new careers. Check Inter U20 and U18 before changing graphics in an older save.

| Inter U20 | Inter U18 | Graphics for this save |
|---|---|---|
| `2000778270` | `2000778299` | Standard 0.95.0 pack |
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

[0.94.0 · YIL 0.16.0](TEST-2026-2031.md) · [YIL 0.15.0 · English](TEST-10-SEASONS.md) · [YIL 0.15.0 · Italiano](COLLAUDO-10-STAGIONI.md)
