# FM27 – Italian Youth Revolution  Playable U23, U20 & U18 League

Editor rules for Football Manager 27: playable U23, U20 and U18 teams, including the three Allievi A/B groups, Primavera 1 and 2, a 36-team UEFA Youth League league phase, and the Viareggio domestic cup.

**Version 0.93.2** · [GitHub downloads](https://github.com/Matt7046/fm27-italian-youth-revolution/releases/tag/V.0.93.2) · [Colors Dev downloads and load order](https://colorsdev.tech/fm27-italian-youth-revolution/#install)

**V.0.94.0 · Test build** · [10-season results and squad sizes](TEST-10-SEASONS.md) · [Collaudo di 10 stagioni e consistenza delle rose](COLLAUDO-10-STAGIONI.md) · [Colors Dev](https://colorsdev.tech/fm27-italian-youth-revolution/#collaudo)

## Version and Fix numbering

The numbered database updates use the **FixNN** labels: version **0.92** corresponds to **Fix92**. The **V.0.93.2** label above is a package and file-order revision; it still contains the Fix92 competition rules and is not Fix93.

## Numerazione versione e Fix

Gli aggiornamenti numerati del database usano le etichette **FixNN**: la versione **0.92** corrisponde a **Fix92**. La sigla **V.0.93.2** riportata sopra indica una revisione del pacchetto e dell’ordine dei file; mantiene le regole di Fix92 e non è Fix93.

Created by [Colors Dev, Matteo Santangelo's software studio](https://colorsdev.tech/). Explore the [Italian Youth Revolution project page on Colors Dev](https://colorsdev.tech/fm27-italian-youth-revolution/) for the mod overview, downloads and documentation.

**XML manuals for future Football Manager editions:** [English](MANUALE_XML_PER_CHATGPT_EN.md) · [Italiano](MANUALE_XML_PER_CHATGPT.md)

![Italian Youth Revolution – playable U23, U20 and U18](WorkshopMedia/Italian_Youth_Revolution_U23_U20_U18.jpg)

## Youth Intake Live for Windows

[Youth Intake Live](https://github.com/Matt7046/fm27-youth-intake-live) is an optional companion plugin. It places March intakes in the U18s at AI-managed Inter, Milan, Atalanta and Juventus. On 2 July it handles age-group moves at all 37 clubs, including yours. Players leaving the U20s join the U23s where available or the first team elsewhere.

[Download the plugin](https://github.com/Matt7046/fm27-youth-intake-live/releases/latest) · [Setup and limitations](https://colorsdev.tech/fm27-youth-intake-live/) · [Guida in italiano](https://github.com/Matt7046/fm27-youth-intake-live/blob/main/GUIDA-LOCALE.md)

Install [BepInEx 6 IL2CPP for Windows x64](https://builds.bepinex.dev/projects/bepinex_be/785/BepInEx-Unity.IL2CPP-win-x64-6.0.0-be.785+6abdba4.zip) first. Follow the [English instructions](https://github.com/Matt7046/fm27-youth-intake-live/blob/main/SETUP-EN.md) to enable the plugin on a separate local save.

## Canonical file

**`FM27 – Italian Youth Revolution  Playable U23, U20 & U18 League.xml`**

This is the only rules file to edit and load. Do not recreate `test.xml` for ongoing work.

The **0.93.2** FMF in this repository uses the same rules as the canonical XML. The version prefix changes file ordering. The original Fix92 competition rules remain in place. Allievi finalists now come directly from the three U18 group tables. The Primavera Super Cup can select the Coppa Primavera runners-up after a domestic double. All seven leagues passed verification in the Editor.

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

## Install 0.93.2 · Load order and logos

1. Download the [full package](https://github.com/Matt7046/fm27-italian-youth-revolution/releases/download/V.0.93.2/FM27-Italian-Youth-Revolution-V.0.93.2-package.zip) or the standalone FMF. Copy one FMF to `Documents\Sports Interactive\Football Manager 27\editor data\`. Keep the `0.93.2` prefix. The XML is for editing.
2. For the optional badges, copy the folders inside [Graphics](Graphics) to `graphics\logos\` in the same FM27 user folder. Replace any previous U18 and U20 configuration files and restart FM27 completely.
3. Enable one copy of Italian Youth Revolution when starting a new career. Check that `0.93.2 - FM27 – Italian Youth Revolution` appears before `FM27 NextGen Wonderkids Database by Passion4FM` if you use both. Disable any other copy, including an older [Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3847441908) version.

**Italiano.** Copia un solo FMF da `Workshop` in `Documenti\Sports Interactive\Football Manager 27\editor data\`. Mantieni il prefisso `0.93.2` e copia le cartelle di `Graphics` in `graphics\logos\`. Sostituisci i precedenti `config.xml` U18 e U20, chiudi completamente FM27 e riaprilo. Quando crei la carriera controlla che la mod preceda Passion4FM, se lo usi. Attiva una sola copia della mod.

### One badge pack with or without Passion4FM

The [youth badge ZIP](https://github.com/Matt7046/fm27-italian-youth-revolution/releases/download/V.0.93.2/FM27-Italian-Youth-Revolution-V.0.93.2-logos.zip) includes 40 U18 and 52 U20 badges. The full package also includes [Viareggio and Youth League logos](Graphics/Italian%20Youth%20Revolution%20-%20Loghi%20Competizioni) for IDs `2000590545` and `2000590546`. Both downloads use the same youth IDs.

**Existing careers.** File order affects new careers. Check Inter U20 and U18 before changing graphics in an older save.

| Inter U20 | Inter U18 | Graphics for this save |
|---|---|---|
| `2000778270` | `2000778299` | Standard 0.93.2 pack |
| `2000778272` | `2000778301` | Keep the [legacy +2 configuration](LogoConfigs/Passion4FM-ID-plus-2) |

**Carriere esistenti.** Il pacchetto standard funziona con o senza Passion4FM quando gli ID coincidono con la prima riga. Se la tua partita usa gli ID della seconda riga, conserva i vecchi file +2. Altri database possono produrre ID diversi. Cambiare l’ordine dei file non modifica gli ID già salvati.

Club badges come from [FMG Vapour Logos](https://footballmanagergraphics.com/files/category/187-fmg-vapour-logos/).

## Baseline

- Primavera 1 (`43344138`): type `division` (selectable affiliates)
- Primavera 2: 2×16 groups, promotion min/max **3** (aligned with P1 relegations)
- Primavera league history on the U20 affiliate; Youth League / Viareggio on the senior club

## Repo

https://github.com/Matt7046/fm27-italian-youth-revolution
