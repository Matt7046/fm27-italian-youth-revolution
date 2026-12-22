# FM27 – Italian Youth Revolution  Playable U23, U20 & U18 League

Editor rules for Football Manager 27: playable U23, U20 and U18 teams, including the three Allievi A/B groups, Primavera 1 and 2, a 36-team UEFA Youth League league phase, and the Viareggio domestic cup.

**Fix92 downloads** · [Editor data and logos](https://github.com/Matt7046/fm27-italian-youth-revolution/releases/tag/Fix92) · [Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3847441908)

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

The canonical XML and Workshop FMF contain **Fix92**. Allievi finalists now come directly from the three U18 group tables. The Primavera Super Cup can select the Coppa Primavera runners-up after a domestic double. All seven leagues passed verification in the Editor.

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

## Install

1. Copy the `.xml` into `Documents\Sports Interactive\Football Manager 27\editor data\`
2. Open it in the FM27 editor and save (creates the `.fmf`)
3. Start a new career with the data file enabled

## Optional club logos

Copy the desired folders from [Graphics](Graphics) into
`Documents\Sports Interactive\Football Manager 27\graphics\logos\`, then reload the skin or restart FM27.

- **Under 18:** 40 affiliated clubs.
- **Under 20:** 52 entries from the existing Under 20 logo pack.
- **Competitions:** the new Viareggio and UEFA Youth League records (IDs
  `2000590545` and `2000590546`). The two PNGs and their `config.xml` are in
  [Italian Youth Revolution - Loghi Competizioni](Graphics/Italian%20Youth%20Revolution%20-%20Loghi%20Competizioni).

### Club logo IDs with Passion4FM

Check the IDs of Inter's youth teams in your save. The standard pack uses
`2000778270` for Inter U20 and `2000778299` for Inter U18. If you see
`2000778272` and `2000778301`, install the standard folders first. Then copy
the two [alternative configuration files](LogoConfigs/Passion4FM-ID-plus-2)
over the matching `config.xml` files in the U20 and U18 folders. Restart FM27.
The competition logos stay unchanged. Other data files can change the IDs again.

**Italiano.** Se la tua carriera mostra Inter U20 `2000778272` e Inter U18
`2000778301`, installa il pacchetto base e sostituisci i due `config.xml`
nelle cartelle U20 e U18 con quelli per [gli ID spostati di due posizioni](LogoConfigs/Passion4FM-ID-plus-2).
Riavvia FM27. Per gli ID `2000778270` e `2000778299` usa i file standard.
Con altri ID occorre controllare gli abbinamenti della singola carriera.

Club badges come from [FMG Vapour Logos](https://footballmanagergraphics.com/files/category/187-fmg-vapour-logos/).

## Baseline

- Primavera 1 (`43344138`): type `division` (selectable affiliates)
- Primavera 2: 2×16 groups, promotion min/max **3** (aligned with P1 relegations)
- Primavera league history on the U20 affiliate; Youth League / Viareggio on the senior club

## Repo

https://github.com/Matt7046/fm27-italian-youth-revolution
