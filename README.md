# FM27 – Italian Youth Revolution  Playable U23, U20 & U18 League

Editor rules for Football Manager 27: playable U23, U20 and U18 teams, including the three Allievi A/B groups, Primavera 1 and 2, a 36-team UEFA Youth League league phase, and the Viareggio domestic cup.

**Download the editor data and optional logo pack:** [GitHub repository](https://github.com/Matt7046/fm27-italian-youth-revolution)

Created by [Colors Dev, Matteo Santangelo's software studio](https://colorsdev.tech/). Explore the [Italian Youth Revolution project page on Colors Dev](https://colorsdev.tech/fm27-italian-youth-revolution/) for the mod overview, downloads and documentation.

**XML manuals for future Football Manager editions:** [English](MANUALE_XML_PER_CHATGPT_EN.md) · [Italiano](MANUALE_XML_PER_CHATGPT.md)

![Italian Youth Revolution – playable U23, U20 and U18](WorkshopMedia/Italian_Youth_Revolution_U23_U20_U18.jpg)

## Canonical file

**`FM27 – Italian Youth Revolution  Playable U23, U20 & U18 League.xml`**

This is the only rules file to edit and load. Do not recreate `test.xml` for ongoing work.

The canonical XML contains Fix84. Its Youth League selection follows Champions
League qualifiers more closely. In a 2029/30 save, all 32 non-Italian parent
clubs matched; 34 of 36 clubs matched overall. The six-round league fixture
plan and progression to the knockout stage were checked in that save.

Fix84 also corrects the parent affiliation of 23 Italian Under 20 clubs. Brescia
Under 20 is linked to Union Brescia. The updated rules passed the Editor's 7/7
competition check on 18 December 2026; a new-career test is still needed.

The `Workshop/` FMF contains Fix84. Earlier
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

The folders contain the PNGs and their FM graphics mappings. The logos come from
[FMG Vapour Logos](https://footballmanagergraphics.com/files/category/187-fmg-vapour-logos/)
and the official sites of [Union Brescia](https://unionbrescia.com/),
[AC Trento](https://www.actrento.com/) and [FC Crotone](https://www.fccrotone.it/).

## Baseline

- Primavera 1 (`43344138`): type `division` (selectable affiliates)
- Primavera 2: 2×16 groups, promotion min/max **3** (aligned with P1 relegations)
- Primavera league history on the U20 affiliate; Youth League / Viareggio on the senior club

## Repo

https://github.com/Matt7046/fm27-italian-youth-revolution
