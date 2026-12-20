# FM27 – Italian Youth Revolution  Playable U23, U20 & U18 League

Editor rules for Football Manager 27: playable U23, U20 and U18 teams, including the three Allievi A/B groups, Primavera 1 and 2, a 36-team UEFA Youth League league phase, and the Viareggio domestic cup.

**Download the editor data and optional logo pack:** [GitHub repository](https://github.com/Matt7046/fm27-italian-youth-revolution)

Created by [Colors Dev, Matteo Santangelo's software studio](https://colorsdev.tech/). Explore the [Italian Youth Revolution project page on Colors Dev](https://colorsdev.tech/fm27-italian-youth-revolution/) for the mod overview, downloads and documentation.

**XML manuals for future Football Manager editions:** [English](MANUALE_XML_PER_CHATGPT_EN.md) · [Italiano](MANUALE_XML_PER_CHATGPT.md)

![Italian Youth Revolution – playable U23, U20 and U18](WorkshopMedia/Italian_Youth_Revolution_U23_U20_U18.jpg)

## Canonical file

**`FM27 – Italian Youth Revolution  Playable U23, U20 & U18 League.xml`**

This is the only rules file to edit and load. Do not recreate `test.xml` for ongoing work.

The canonical XML and `Workshop/` FMF contain **Fix91**. The author confirmed
the corrected U23 affiliations for Juventus, Milan and Atalanta, automatic
placement of new youth players in U18 teams at clubs without a U23, and U20
teams in the Primavera Super Cup. Fix89 restores the original reputation of
37 matching U20 clubs. Fix91 gives 40 U18 clubs differentiated reputations
from 1040 to 1500, below the corresponding U20 clubs where paired; Inter U20
is 1950 and Inter U18 is 1500. Fix90 passed the Editor's 7/7
competition check on 19 December 2026 and combines the Italian and
Spanish advanced rules. In the author's game test, Spanish clubs use their
U19 teams without an extra fictional U18; Viareggio no longer selects Spanish
U18 teams. Fix91 contains 41 advanced rule records and 9,090 database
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
