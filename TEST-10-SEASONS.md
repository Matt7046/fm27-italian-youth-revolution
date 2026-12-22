# Italian Youth Revolution · 10-season test

[Italiano](COLLAUDO-10-STAGIONI.md) · [Colors Dev](https://colorsdev.tech/fm27-italian-youth-revolution/#collaudo)

One Football Manager 27 career from 31 August 2026 to 10 August 2036, using a test build of Italian Youth Revolution V.0.94.0 with Youth Intake Live 0.15.0. We analysed 41 saves, including the initial save and 40 quarterly checks. **Version 0.93.2 remains the public download.**

| Check | Result | What we checked |
| --- | ---: | --- |
| Champions and Youth League | 360/360 | Each season we matched the 36 clubs in the Champions League league phase to the parent clubs of the 36 youth sides on the corresponding Youth League path. |
| B teams in the Youth League | 0 | We checked for B, II and second teams across all observed rounds, including the domestic champions path. |
| Senior sides in the Allievi | 0 | We checked the three groups and finals for senior teams taking an U18 place. Each season featured 40 sides. |
| Italian U20 affiliates | 4,495/4,495 | We checked that every Italian U20 affiliate defined by the mod was linked to the expected parent club in each save. |
| Badge IDs | 92/92 | We matched 52 U20 and 40 U18 team IDs to the graphics pack. This checks the mappings without visually inspecting every badge. |
| XML changes | 89,693 | The number of edits in the cleaned XML file matched the count recorded in every save. |
| YIL youth intakes | 10/10 | Each March we checked Youth Intake Live (YIL) intakes into the U18 squads of AI-managed Inter, Milan, Atalanta and Juventus, and the return to normal squad order. The four clubs took in 593 players in total. |

## How large are the squads?

On 10 August 2036, the 192 squads had 6,938 assigned players. The averages are snapshots from 31 August 2026 and 10 August in 2031 and 2036. The range shows each division’s smallest and largest squads in the final save.

| Division | Teams | Avg. 2026 | Avg. 2031 | Avg. 2036 | Range 2036 | Players 2036 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Serie A | 20 | 27.9 | 55.0 | 56.2 | 24–73 | 1,124 |
| Serie B | 20 | 27.3 | 47.0 | 50.4 | 22–82 | 1,007 |
| Serie C | 60 | 25.2 | 27.6 | 31.5 | 19–111 | 1,889 |
| Primavera 1 | 20 | 31.9 | 35.6 | 32.3 | 17–50 | 646 |
| Primavera 2 | 32 | 18.9 | 36.2 | 41.3 | 12–99 | 1,320 |
| Allievi U18 | 40 | 13.3 | 25.0 | 23.8 | 13–43 | 952 |

We counted each player once, in the squad assigned in the save. Competition registration lists can be shorter. Each snapshot uses that season’s participants, including U23 sides playing in senior divisions. For example, on 18 May 2034 Südtirol U20 had 95 assigned players. Season statistics listed 27 players with at least one league appearance.

## Observations and limitations

- July moves were checked separately. YIL recorded 3,854 squad moves on 2 July across the 37 participating clubs over the test period. In the first checks on 3 July each year, 3,825 of 3,854 moves showed the player in the intended squad. In 2029, 12 Salernitana players were in their original squads. In 2033, 15 players were in their original squads and one was listed in neither squad. In 2035, one Pisa player was in his original squad.
- We checked internal U20 squads at loaded clubs in Azerbaijan, Albania, Armenia, the Faroe Islands and Georgia. Pyunik in Armenia had a U18 squad but no internal U20 squad. In 2035/36 Qarabağ reached the Champions League league phase and its internal U20 side played in the Youth League. No club from the other four associations reached that Champions League stage in this career.
- FM Save 0.21.0 has partial support for build 27.2.1. These findings cover this career and the data available in its saves and plugin logs.
