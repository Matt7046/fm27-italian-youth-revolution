# XML manual · Italian Youth Revolution

**1.1 filenames.** Set the Editor Title to `FM27 Italian Youth Revolution 1.1`. Save and then rename the on-disk file to `110-FM27-Italian-Youth-Revolution.fmf`. Check the internal title in the new-career selector and the load order if you use other mods.

Matt7046’s **V.1.00.0** is the published baseline. The next section documents the **V.1.01.0** candidate. Read packed `large` values and IDs from the Editor export for the edition being changed.

## FM27 · 1.1 · Primavera 3 and Primavera 4 in Advanced Rules

FM27 database 2700 calls the Primavera 3 parent competition «Campionato Berretti» (ID 43344142). Lega Pro introduced Primavera 3 and Primavera 4 through the Berretti reform. The mod uses «Campionato Primavera 3» on the original ID to preserve references and history. The vanilla database already marks the old Primavera 3 groups C–G as defunct. [FIGC bulletin 109/A](https://www.lega-pro.com/com/2021-56L.pdf#page=1)

In FM28, check the 24 native Primavera 3 entries and the 22 Primavera 4 entries before placing the U20 affiliates in their groups. Open **Database → Competitions → Teams Including Child Comps → Reserve Teams**. To replace a native reserve with the same club’s affiliate, mark the original reserve unused and clear its division under **Clubs → Reserve Teams → Reserve Teams to Create**. Keep the affiliate entry separate. The FM27 XML uses property `1129542259` for both changes. Export the row from the FM28 Editor to obtain the correct division and stadium identifiers.

Version 1.1 registers both divisions as national competitions and leaves Primavera 3 and 4 outside the playable levels. In a new career, verify the 12/12 and 11/11 entrants, the double round-robin schedules and the available jobs. Three teams move in each direction between levels 1 and 2, and two in each direction between levels 2 and 3 and between levels 3 and 4. The Primavera 3 and 4 play-offs pair the second and fifth eligible sides and the third and fourth. The top eligible side enters the final. The higher-ranked side hosts the second leg. Check competitive appearances read by Youth Intake Live 0.21.

Version 1.1 keeps the native Youth League history and corrects the year 2025 in the active competition record. The Youth League selectors and calendar follow 1.00.0. Save and reload a new career before using **Continue**, then verify the fixtures involving the Spanish and Portuguese U19 teams. The native-history change in the V.1.01.0 section below applies to that trial.

## FM27 · V.1.01.0 · Youth honours and the FM28 migration

V.1.01.0 fixes historical honours while retaining the existing team selectors and calendars. Viareggio honours belong to Italian U18 affiliates. Italian UEFA Youth League and NextGen Series honours belong to U20 affiliates. Edit **Database → Competitions → History** separately from the advanced rules that select entrants.

| Competition | Change |
| --- | --- |
| Viareggio Tournament | The playable FM27 record (DBID 2000590545) keeps all 78 original rows and assigns 172 placings by 27 Italian clubs to their U18 affiliates. Overseas placings are preserved. Set the retired record (43131832) to an empty history before its removal flag. |
| UEFA Youth League | Keep the history on the record used by the active rules. Milan U20 remains the 2023/24 runner-up. The Barcelona–Trabzonspor row ends in 2025. Clear the history of the inactive record (214404). |
| NextGen Series | Replace the history on the original record (209137), which remains inactive. Inter U20 won in 2011/12. Preserve both podiums from the base database. |
| National U18 Serie A/B Championship | Add only the FIGC winners to the main competition that awards the title (2000590558 in FM27). Group records carry no national titles. |

Record Genoa (2020/21), SPAL (2021/22 and 2022/23), Genoa (2023/24), Torino (2024/25) and Inter (2025/26) as U18 champions. The experimental 2019/20 season had no champion. V.1.01.0 uses a separate historical SPAL U18 record with no competition entries or affiliations. The database no longer supplies the original SPAL U18 and Ars et Labor Ferrara is a different club. See the [FIGC roll of honour through 2024/25](https://www.figc.it/it/giovani/news/under-18-professionisti-il-torino-fa-la-storia-2-1-alla-roma-ai-supplementari-e-il-primo-scudetto-vegliato-uvyajit9), the [FIGC 2025/26 title report](https://www.figc.it/it/giovani/news/under-18-professionisti-inter-campione-ditalia-3-0-al-bologna-ai-rigori-al-dino-manuzzi-xhp8y7mx) and the [UEFA 2024/25 archive](https://www.uefa.com/uefayouthleague/history/2025/).

### Historical Under 18 and Primavera league tables

Use **Database → Clubs → History → League History** for each affiliate’s regular-season results. The initial candidate adds 302 club-seasons across 82 affiliates. The expanded candidate adds four Latina and Mantova U20 rows from the native Primavera 3 divisions. Place league history list changes after the affiliate creation records so the Editor can apply them. It covers the six Under 18 seasons from 2020/21 to 2025/26 and the four Primavera 1 and Primavera 2 seasons from 2022/23 to 2025/26. Each row preserves the published position, number of teams, matches, points, wins, draws, losses, goals for and goals against. The separate roll of honour records the title awarded after the play-offs. The mod’s Serie C Under 18 league and affiliates without a verifiable league table receive no invented results. A variant pending testing assigns Feralpisalò’s three Primavera 2 seasons to Union Brescia U20, following the unchanged registration number. The former Brescia’s results remain with its own affiliate. The Viterbese row stays unassigned in the audit CSV. [FIGC, notice 238/AA](https://files.figc.it/version/c%3AYWQ0ODk1MjgtYzY3MC00%3ANWQ0NTllYjctNDJhYy00/238%20-%20ART%20126%20CGS%20-%20LEALI%20-%20UNION%20BRESCIA.pdf#page=1)

The FM27 export uses club table `3` and property `1131178099`. Export a complete example list to verify the structure of `new_value`. Resolve the parent club and division references before importing. Multiple records may have held the same name during database editing. Preserve existing history when extending it and check that wins, draws and losses add up to matches played. The `year` field uses the year in which the season ended. Main Under 18 sources are the [2024/25 FIGC standings](https://files.figc.it/version/c%3AY2RkMmRhNGItNDNlMC00%3AYjE1NTNmOTktODA1Ni00/cu141-risultati-gare-dal-17-al-18-05-2025.pdf#page=13) and [2025/26 FIGC standings](https://files.figc.it/version/c%3ANmUzYTk0NGYtNDc2NC00%3AYmRhMzU3YzUtZjQwMS00/c.u.157%20-%20risultati%20gare%20del%2030%20e%2031-05-2026.pdf#page=10). The audit CSV keeps the source per row. Crotone’s 17 defeats in Primavera 2 2024/25 are confirmed by the [Romagna Sport standings](https://www.romagnasport.com/tuttocalcio/classifica.php?anno=2024&gir=891).

In FM28, inspect the affiliates’ historical league chart and all-time records in a fresh career. Then finish a league season while managing an Under 18 and a Primavera team. Compare the points and goals notifications to the imported results. Real-world leagues may play a different number of games from the mod. Inter U18 had 41 points and 46 goals in 20 matches in 2020/21. The history includes that shorter season. [FIGC 2020/21 bulletin](https://www.figc.it/media/141597/cu134.pdf#page=8)

In FM27, the full candidate passed all eight Editor checks and launched a new career. Inter U18’s records show 41 to 81 points and 46 to 92 goals scored. Inter U20’s records show 55 to 74 points and 53 to 71 goals scored. In the first test, with two historical Under 18 seasons and four Primavera seasons already imported, Inter U18 finished fifth with 39 points from 24 matches. The inbox search on 30 June 2027 showed one record notice for draws and no records for points or goals. That run covers a season without a league title.

In the full candidate test, two human managers took over on 13 April 2027 and went on holiday through 30 June. Bologna U20 won Primavera 1 after finishing the regular season with 68 points and 52 goals conceded in 38 matches. Atalanta U18 won its group with 58 points and 17 goals conceded in 24 matches. Juventus won the national Under 18 title. Neither inbox showed a lowest-points record or duplicate goals-conceded notices. FM described Atalanta’s zero defeats as a negative record while showing the correct count. Its finishing-position notice also treated the mod’s Group A as a first season. The test save is `Collaudo 1010 Completo.fm`.

In the no-record control save, `Collaudo 1010 Fiorentina.fm`, Fiorentina U20 finished third with 64 points, 62 goals scored and 42 conceded in 38 matches. All three figures fell within its historical ranges (37–69, 52–77 and 35–54). On 30 June 2027 its inbox searches for records, points and goals conceded were empty. Monza U20 finished 14th with 52 points and received no team record notices. The one record notice concerned Mathis Mout’s individual average rating. In a separate save, Sassuolo U20 correctly received a notice after scoring 50 goals, one below its historical minimum.

Matching by parent club ID confirms at least one historical league table entry for every first-season Primavera 1 participant, 30 of 32 Primavera 2 participants, and 23 of 40 Under 18 A/B participants. Latina and Mantova played in Primavera 3 in 2025/26. Serie C Under 18 is a league added by the mod. The FIGC runs a Serie C Under 17 championship. Keep the two age groups distinct when comparing archives. [Lega Pro](https://www.lega-pro.com/com/2526-67PR3.pdf) · [FIGC](https://www.figc.it/it/full-html?path=/giovani/competizioni/competizioni-giovanili-maschili)

Check the seasons already supplied by the base database before editing senior clubs. Inter has 82 native entries and Vado has 58. For the Vado 2023/24 correction the Editor exports a `record` in `new_value`, with `lsop=1`, `id=1886151033` and `olvl` identifying the original row. The edit changes matches from 39 to 38 (17 wins, 14 draws and 7 losses), in agreement with the LND, and preserves the rest of the history. Use a reference export from the current database for senior corrections. [Final LND standings 2023/24](https://tccdb-storage.tcccdn.com/storage/documenti/88/8889ccf0b19c6ad4dd9623a4bebefd56.pdf#page=3)

### Repeating the work in FM28

1. Start with a clean base database. Identify the active competitions, any inactive predecessors, and the U18/U20 affiliates. Alternate database names include «Coppa Internazionale Giovanile» for Viareggio and «Euro Coppa Under 20» for NextGen.
2. Duplicate the original competition in a temporary Editor session, copy its **History** to the duplicate, and export an XML. Extract the history list and omit the temporary competition.
3. Resolve identifiers again for the new game edition. In FM27 the history property is `1667789684`. Store the entire list on the actual competition `db_unique_id`. Resolve affiliate `Ttea` references using parent-club relationships and exports from the same game edition. Two packed `large` references can differ even when their displayed DBID matches. For replaced cups, set the old history to empty and place the re-mapped history on the active competition.
4. Test all rules in the Editor, save the verified FMF and start a fresh career with one version of the mod. Check the competition roll of honour and senior, U20 and U18 club honours. Look for Inter U18’s eight historical Viareggio wins, Napoli U18’s 1975 title, Milan U20’s Youth League runner-up entry, Inter U20’s 2012 NextGen win and the six national U18 champions. Pre-game changes apply to new careers.

## FM27 · V.1.00.0 · XML and test results

Play with `100-FM27-Italian-Youth-Revolution.fmf`. The full release XML contains 154,931 changes and 75 advanced-rule blocks. The GitHub copy removes indentation to meet the file size limit. Preserve rule order, XML elements and attributes from the export.

The U18 Serie A/B and Serie C leagues replace the playable Under 17 competitions. The old competition IDs retain their history and are inactive. The Primavera friendly tournament starts on 30 July and runs for five matchdays. Check that it ends before competitive fixtures. The Youth League uses the U20 affiliates of qualifying Italian clubs. To add internal U18 teams in another country, load a clean database and add national rules. Select the existing competition, verify the standalone export, then merge it after the Italian file. In-game verification includes the age limit, the actual team entered and any B team.

Keep AC San Marino Calcio and San Marino Academy separate, including staff records at their parent clubs. Grey players at the Academy also depend on which nations are loaded.

[Youth Intake Live 0.18.0](https://colorsdev.tech/fm27-youth-intake-live/#setup) combines age-group moves, intake routing and goalkeeper coverage on 30 July. AI contract reviews start with the first eligible save from 1 June, including autosaves. It revalidates pending changes when a copy is reloaded. The [twenty-season test](TEST-100-2026-2046.md) uses one FMF, an unemployed manager and FM Academy Manager disabled.

## FM27 · V.0.96.0 · XML and test results

The full XML in the release ZIP contains 154,699 changes and 51 rules files. The repository copy uses less line indentation to fit GitHub’s size limit. Its element names, attributes and order were checked against the Editor export. Use `096-FM27-Italian-Youth-Revolution.fmf` in the game.

Italy’s intake takes place in July. The database retains the domestic Under 18 structure introduced in V.0.95.0. Italy’s Under 20 affiliates enter the UEFA Youth League and its Under 18 affiliates enter Viareggio. Keep AC San Marino Calcio and San Marino Academy separate and verify the actual staff assignment as well as the contractual employer. FM can use grey players at the Academy when the San Marino league is inactive.

The optional Youth Intake Live 0.17.0 plugin identifies the database rules when opening a YIL copy. Its 30 July check combines age-group moves, intake routing and goalkeeper coverage. Contract reviews use the first eligible save from 1 June, including a normal FM autosave. The [English setup guide](https://colorsdev.tech/fm27-youth-intake-live/#setup) and [ten-season test report](TEST-096-2026-2036.md) document how to repeat the checks.

## Testing towards V.1.0

V.0.96.0 covers promotion of overage U18 players, unwanted returns from the Primavera, eligible goalkeepers from other squads and generating one goalkeeper at intake when the whole club lacks one. Dynamic features depend on Youth Intake Live. Test N predates these changes. V.0.97, V.0.98 and V.0.99 are optional bug-fix releases. Reserve FM Academy Manager compatibility testing for V.1.0, intended to stay stable over an extended period.

## FM27 · V.0.96.0 · Local test N, staff and San Marino Academy

V.0.95.0 was the baseline at the start of this test. Test N is an experimental variant with 154,697 XML changes. Keep "096-Staff-N.xml" and "096 - Italian Youth Revolution V.0.96.0 - Staff N.fmf" together. Start a new career with only this FMF, a large database, the Italian men's leagues through U18 C and extra filters for San Marino residency, nationality and top division. Leave the San Marino league inactive. The final Editor message could not be read. FM loaded all eight Italian levels.

**Initial staff.** Identify the team attached to the job and then check the employer. The parent club may hold the contract. Include secondary roles. Check the manager, assistant, coach, goalkeeping coach, fitness coach, physio, scout and analyst. Count Milan Futuro only once across U23 and Serie D. The initial check covered 315 teams and 2,520 roles. The 31 changes included 28 replacements for fictional staff. There are 765 fictional profiles left, none as head coaches. On 10 August 2031, the reader identified 1655 of 2520 roles across 315 teams, with 77 complete. Contracts expire and the set of participating clubs changes each year. When the reader shows only the employer, verify the assignment in the game before adding a new person.

**Academy.** Keep AC San Marino Calcio (2000113410) separate from San Marino Academy (60021565). The Academy U22 retains 29 of its initial 42 players. The U18 side (2000782836) receives 13 players born in 2009 or later, including a goalkeeper, with contracts at the parent club. Its U20 (2000787238) remains outside active leagues. All 13 played in season one. Each season, subtract 17 from the season start year to find the earliest eligible birth year. On 10 August 2031 the U18 squad contains 11 players, 0 eligible. The whole club has 4 eligible players including 0 goalkeepers. Replenishment remains unresolved. On 10 August 2031 the U18 screen showed 33 names including greyed-out players. Of the 11 identified in the save, ten were born in 2009 and one in 2010. The U18 and U20 staff screens were empty. FM listed the chairman, a director and a club doctor for the senior team.

**Five-season test.** Unemployed manager from 31 August 2026 to 10 August 2031, Youth Intake Live 0.16.1 and 21 snapshots. All 275 competition checks passed. All 21 snapshots retained the expected 4,496 U18 sides, 4,495 U20 sides and 92 logo IDs. All 180 Champions League entries matched their Youth League parent clubs. No B teams appeared in the Youth League and no senior teams entered U18 groups. At least one U23 took part in Serie B in 3 seasons. When Inter U23 and Juventus Next Gen were both in B, the U18 A and B groups had 12, 13 and 13 teams. No fixtures ran on the nine original U17 IDs. No confirmed overage players were identified in 5442 readable reports from 6508 U18 matches. The four clubs with U23s received 306 new U18 players across five intakes. The first July observations confirmed 929 moves across 37 clubs.

**Age limits and contracts.** Track the same ID from June to the first summer snapshot. The birth year cutoff changed from 2013 to 2014. At five of the six clubs without an eligible keeper, the June keeper was still at the club and had aged out. San Marino Academy already lacked an eligible keeper in June. Of 97 U18 squads, 12 had fewer than eleven eligible players and 19 lacked an eligible keeper. Other squads at the same clubs had enough players to cover eight and thirteen of those cases respectively. Distinguish release requests from outcomes. Of 1,443 requests with a later snapshot, 1,370 players had no club or contract expiry, 62 were at a different club and 11 were inconclusive. Another 533 requests dated 10 August require a later snapshot. None of the 103 goalkeeper requests involved a U18-eligible keeper.

**Limits.** At the end, 11 U18 squads had fewer than 11 assigned players and 18 had no assigned keeper. Across each club's squads, 4 clubs had fewer than 11 eligible players and 6 had no identifiable eligible goalkeeper. Check internal assignments before trying to increase intake size. The reader flagged FM 27.2.1 as unverified and reported club data warnings. Compatibility with FM Academy Manager still needs testing.

## FM27 · V.0.95.0 · Rules and verification

**Previous baseline V.0.94.0.** Pair the XML with its matching FMF. The [2026–2031 test for 0.94.0](TEST-2026-2031.md) recorded 180 out of 180 parent club matches between the Champions League and Youth League. Version 0.94.0 includes 4,495 Italian U20 affiliates, a parent club selector for Italian qualifiers even where a U23 exists, internal youth sides in Azerbaijan, Albania, Armenia, the Faroe Islands and Georgia, and an internal U20 side replacing Pyunik’s third team.

### Under 18 competitions

V.0.95.0 converts the two former Allievi U17 competitions and their seven groups to Under 18, using nine new competition IDs and preserving the originals for history. The group structure draws on the [FIGC U17 A and B competition](<https://files.figc.it/version/c%3AMjY3ZGQ2YTAtYTVkNi00%3ANTJjY2I4YmQtNzI0Yi00/c.u.012%20All.%202%20-%20Under%2017%20Serie%20A%20e%20B%20regolamento%202026-27.pdf>) and [U17 Serie C](https://www.figc.it/it/giovani/competizioni/under-17-serie-c). The mod uses U18 teams, retains the U18 → U20 pathway and keeps Italian U18 sides in Viareggio.

| Competition | File, level and ID | Groups | Intended finals |
| --- | --- | --- | --- |
| Under 18 Serie A and B | `ita_u18_0`, 6, `2000590558` | A–C, `2000590561`–`2000590559`. 36–40 clubs, 12–14 per group | Top four in each group plus the two best fifth-placed sides. The top two in each group enter the quarter-finals. 14 clubs, 17 matches |
| Under 18 Serie C | `ita_u18_1`, 7, `2000590557` | A–D, `2000590556`–`2000590553`. 54–61 clubs, 13–16 per group | Four eligible clubs per group. 16 clubs, 27 matches |

Senior league membership determines each season’s entry list. Two promoted U23 sides in Serie B should leave 38 U18 affiliates in A/B. Forcing a total of 40 previously brought in the first teams of Olbia and Taranto in 2028/29 and carried them into Viareggio. Use `real_life_number_group_teams` as a reference, flexible limits, `larger_groups_at_end` for A/B and `north_to_south` for C.

For each parent, check membership with `get_best_division_teams` restricted to that club in divisions `32` and `33` for A/B or `43127171` for C. The first pass of `get_teams_from_pool` with `ignore_teams` excludes affiliates whose parents are absent. The final pool contains only specific U18 teams. Skip the second teams of Atalanta, Inter, Juventus and Milan when creating affiliates. Count one U18 per parent even when two of its teams are in the senior pyramid.

### Coverage, age and San Marino

The original 40 U18 teams keep their IDs. The 4,456 new affiliates have `Cmag=18`, a type 7 `Cafl` link and a reputation generally based on 85% of the U20 reference. In the 58 initial replacements for C, remove only the internal type 12 side matching the original division and stadium record. Clubs down to Terza Categoria have an affiliate ready for a future promotion. Senior leagues below Serie D remain outside the playable setup.

Both competitions use 1 January and `base_year_offset=2`. For 2026/27 check match sheets for birth years of 2009 onwards, independent of the age shown on match day. Separate assigned players, appearances and identifiable match sheet slots.

- **AC San Marino Calcio** (`2000113410`) follows the Italian pyramid and has its own U20 and U18 affiliates.
- **San Marino Academy** (`60021565`) enters the Serie C group stage with its own U18 team. It retains San Marino nationality and competes in Italy. The exception applies solely to this affiliate. Under the [2025/26 FIGC rules, page 2](<https://files.figc.it/version/c%3AMjg4ODZkMGItYjY1Zi00%3AYzc2YzgzYTEtN2FiNy00/cu012-all1-under-17-serie-c-regolamento-2025-26.pdf#page=2>), the Academy counts in the standings but is ineligible for the finals. If it finishes in the top four, the fifth-placed team in the same group takes its place. The reference edition is 2025/26.

### Repeating the checks

1. Start with the export for the correct release. Register both levels in `ita_comps`, including `division_levels`, and update `required_teams`. Keep the two finals separate and the Allievi Super Cup inactive.
2. Import the XML, save under a separate name and choose **Rules → Test Rules → All**. Wait for **8/8** and save the FMF again. Repeat after any edits. A single-level check only validates the level selected.
3. Start a fresh career with one FMF enabled and Italy playable through Under 18 Serie C. Check external name overrides if the UI still displays U17. For the optional plugin, save locally, exit the game, prepare the copy, restart FM and load that copy directly.
4. After each league reset, compare parent IDs against actual participants and standings against finalists. Inspect the first season following a U23 promotion from C to B. Extend the test until one occurs. Counting entrants alone cannot verify their identities.
5. Check the eight Italian entrants at Viareggio, the 36 European pairings, cups, squad sizes and youth hierarchies. Distinguish the XML IDs for Viareggio and the Youth League (`2000590545`, `2000590546`) from the references observed in this career (`51406560`, `736086135`). Recheck them when porting to a new edition.

### Competition names and external overrides

Test D keeps the original IDs. In local database 2700, `No Fake - Competizioni.lnc` sets both long and short U17 names for two competitions and seven groups. The new career setup displayed Under 18 but the save preview still showed U17 Serie C. Keep third-party name files untouched.

V.0.95.0 uses **Database → Competitions → Duplicate** for all nine entries. Export the generated IDs and complete `large` values from the Editor. The new IDs apply to this export. Check the identifiers actually reported in each save.

| Competition | Original IDs | Duplicate IDs in the Editor |
| --- | --- | --- |
| A and B | `43344143` | `2000590558` |
| A and B groups A, B, C | `43344150`, `43344151`, `43344152` | `2000590561`, `2000590560`, `2000590559` |
| Serie C | `43344153` | `2000590557` |
| Serie C groups A, B, C, D | `43344154`, `43344155`, `43344156`, `43344157` | `2000590556`, `2000590555`, `2000590554`, `2000590553` |

1. Keep the 52 history corrections before the nine `COPY` records. Apply 18 long and short names to the duplicates. Set the parent competition of each new group with `cpcm`.
2. Redirect all 50 rule references, including Viareggio, and the 98 initial affiliate division assignments (`Cdvi`). The 99 reserve changes (`CSrs`) still need the old division ID in `olvl` to match their original records.
3. Set `cext=true` on all nine original entries after copying and preserve their history. Check active competitions, fixtures and search results separately in a fresh career.
4. **Advanced Rules → Supercoppa Allievi → General → Inactive** is checked. The database grid may still say “No” under “Extinct”. Also check that this competition has no stages or fixtures. The Primavera Cup and Super Cup remain active. The real [FIGC U18 competition](https://www.figc.it/it/giovani/competizioni/under-18-professionisti) follows a different structure. This mod borrows the U17 A/B and C split and adds no U18 national cup or super cup.

### Verification of the distributed version

The XML contains 134,471 changes and 51 advanced rules entries. The test file’s description was updated for distribution with no changes to the rules. Always repeat full verification after importing again. See the [ten-season test report](TEST-095-2026-2036.md).

Youth Intake Live 0.16.1 is optional. Its contract review reads fixtures for the three U18 A/B groups and matches parent clubs against Serie A and B first teams. With zero to four second teams in Serie B, expect 36–40 U18 teams and 350–354 teams in scope. The competition audit includes Serie C U18 teams. The contract review excludes them. For future ports, recheck all IDs in the save and test at least one season change with a U23 side in Serie B.

---

## Technical archive through Fix91

## 1. Historical baseline and evidence — 20 December 2026

**Fix91 was the baseline for this archive.** Its canonical XML and Workshop FMF are in this repository. Earlier fixes remain useful diagnostic history; they are not the current release.

**Fix91:** Viareggio now selects the eight highest-reputation clubs from the Allievi championship instead of eight fixed teams. Forty Italian U18 clubs have differentiated reputations from 1040 to 1500, below their matching U20 club where paired. The author's saved FMF and exported XML contain 41 advanced-rule records and 9,090 database changes. The export also moves the Champions League initial date to 9 September 2026 at 00:00. SHA-256 XML: `2ec99d3c946f2496f6ef374a998d2a166401c193447ff0760b94ef06279d5c4a`; FMF: `b4ff71df1a9533fa590542940f12263b07bf0e4596f83b2d2f50e69dab1d1c0a`. The dynamic selection still needs a new-career test.

**Fix90:** bundles 27 Italian and 14 Spanish advanced rule records. The Spanish rules use U19 reserve teams. Viareggio no longer requests Spanish U18 teams, which had caused a fictional U18 to appear; the remaining foreign reserve selectors use the closest available youth team. The author reports that Spanish U19 teams now participate correctly in game. The Italian rule group passed 7/7 Editor checks and the FMF was saved after the latest XML export. The Editor does not independently verify the Spanish group when Italy is primary. The XML has 41 rule files and 9,050 database changes. SHA-256 XML: `b3942b77d36fced949a4701ca84874c6e3745a9129af6c3622ecce555b17e561`; FMF: `c95c8444d6440b8f490da372851f472646b21b36e205681daa3f12d9d8a5cfc4`.

**Fix89:** removes the 74 reputation overrides introduced in Fix86 for 37 matching U20/U18 pairs. U20 clubs regain their previous reputation values; the U18 clubs return to 1000. Inter U20 is 1950 and Inter U18 is 1000. The Editor passed 7/7 checks on 19 December 2026, and the FMF was saved afterward. The XML has 27 rule files and 9,050 database changes.

**Fix88:** the discontinued Allievi Super Cup is inactive but retains its historical records. The Premier Division International Cup U21 directly registers the created Juventus Under 20 (DBID `2000230152`) and Milan Under 20 (DBID `2000240996`) clubs instead of the temporary English entries. The author's latest saved Editor export contains 27 rule files and 9,124 database changes. A new career is needed for these database changes.

**Fix87:** the author's final Editor export updates youth competition histories to the created U20 and U18 team IDs, changes Allievi Super Cup selection, and adjusts the Champions League first-match date. The author verified all 7 competition rule sets, saved the FMF and exported the final XML.

| Area | Current status and evidence |
|---|---|
| UEFA Youth League structure | The playable Youth League is now the new record, DBID `2000590546`, with league stage `leag`, champions path `chrt`, and knockout stage `cup `. The original DBID `214404` has no advanced stages. The trailing space in `cup ` is part of the stage ID. |
| Youth League fixtures | The 2029/30 save has six league matchdays of 18 fixtures. All 36 teams faced six distinct opponents, three home and three away. Its table agrees with all 108 league results; the 22 league qualifiers and 10 champions-path qualifiers formed a 32-team knockout round without duplicates. The 2028/29 season reached its final. |
| U23, U20 and U18 affiliations | Fix84 corrects the parent affiliations of 23 Italian U20 clubs. Fix86 adds the author's corrected U23 affiliations for Juventus, Milan and Atalanta. In the author's career test, the computer assigned new youth players to U18 teams at clubs without a U23. |
| Primavera leagues | Primavera 1 and 2 are playable. Fix80 corrected the Primavera 2 promotion playoff final; the winner is promoted to Primavera 1. |
| Youth cups | The Primavera Cup and Super Cup use dedicated squad registration. Fix79 addressed the Cup starting in the second season; in the Fix81 test, the Cup registration list remained visible after reloading the save. |
| U18 and Viareggio | U18 affiliates are playable in all three Allievi A/B groups. The playable Viareggio Tournament uses the new record, DBID `2000590545`. Fix90 removes its Spanish U18 selector and uses the closest available youth team for the remaining foreign selectors. In the author's game test, Spanish clubs use U19 without a fictional U18. |
| Registration after save and reload | In the author's reported test, the Campionato Nazionale Allievi, UEFA Youth League and Viareggio Tournament registration lists remained functional after saving and reloading. The final Fix85 rules passed the Editor's 7/7 checks. |
| Youth League squad registration | Fix59–62 introduced and corrected the independent list, registration windows, and misleading “Unregistered” warning. These are author-reported tests, not blanket validation across all clubs or seasons. |
| Exact Champions-to-Youth-League participants | The historical Fix83 test matched 34/36 parent clubs in 2029/30. The new Fix86 competition has not been compared club by club with the Champions League across multiple seasons. |
| U18/U20 reputations and U21 reserve cup | Fix89 reverses the Fix86 reputation exchange for 37 pairs: U20 regains its prior value and U18 returns to 1000. Fix88 directly registers Juventus Under 20 and Milan Under 20 in the Premier Division International Cup U21. |
| FM28 port and long-run behavior | **Not yet tested.** IDs, enums, dates, selection order, affiliation mapping, and behavior over several seasons must be checked in the FM28 Editor and a new career. |

Canonical Fix90 SHA-256 values:

| Artifact | SHA-256 |
|---|---|
| `FM27 – Italian Youth Revolution  Playable U23, U20 & U18 League.xml` | `b3942b77d36fced949a4701ca84874c6e3745a9129af6c3622ecce555b17e561` |
| `Workshop/FM27 – Italian Youth Revolution  Playable U23, U20 & U18 League.fmf` | `c95c8444d6440b8f490da372851f472646b21b36e205681daa3f12d9d8a5cfc4` |

These hashes identify the files checked for this manual. A later release must record its own hashes and test evidence.

## 2. Open Champions League participant problem

The target remains **36 Champions League clubs mapped one-to-one to 36 youth affiliates** in the Youth League league stage. Fix83 reached the intermediate result in the tested 2029/30 season: all 32 non-Italian clubs match, with four Italian Under 20 teams selected separately. Two of those four Italians do not match their Champions League parents. This is historical evidence; repeat the comparison on the new Fix85 competition.

Earlier experimental XMLs returned different counts, including 27 of 36, and sometimes selected senior sides. Those results are historical; they do not describe Fix83. In the 2029/30 save, the exact remaining mismatch is Milan and Napoli versus Atalanta U20 and Juventus U20.

The FM27 Editor showed the Champions League league stage `leag` at **index 2**. A correct-looking stage ID or index does not prove that the selector can retrieve all 36 clubs on the Youth League selection date. Test these questions separately:

1. What are the exact 36 senior clubs in the Champions League source stage, and when is that list finalized?
2. How many of those clubs does the proposed Youth League selector actually retrieve on its selection date?
3. Does a nation filter remove some clubs? Compare the output before and after the filter without changing other fields.
4. Does the reserve-team conversion return an affiliate, a different age group, the parent senior club, or no club? Record the parent and selected team IDs.
5. Are any clubs duplicated, already assigned to another Youth League path, or displaced by the four Italian Primavera choices?

For each trial, export the Editor XML and diff one selector change against Fix85. Record the exact file, selection date, source list, selected list, team type, Editor result, and new-career result. A rule-verification pass alone cannot establish that the 36 participants are the intended teams.

### Crimea investigation is separate

The FM27 Editor reported a Crimea-related club/qualification error during experimental work. Nation, nation of residence, and cup qualification nation fields were tested on Crimean clubs; an empty cup qualification field did not persist as an empty value in an Editor export. Do not carry Crimea changes into FM28 without a targeted fresh export and test. Preserve the Fix83 baseline while investigating.

## 3. Project goals that must survive a port

- Playable Italian U23, U20 and U18 teams, preserving the senior Serie A–D pyramid and existing affiliations.
- Playable Primavera 1 and Primavera 2. In FM27, Primavera 1 has 20 clubs plus playoffs; Primavera 2 has 32 clubs in two groups.
- Primavera Cup and Super Cup with the intended youth participants, trophy recognition, and independent squad registration.
- Viareggio Tournament with U18 invitees.
- A unified Youth League with league, domestic champions path, and knockout stages in one competition.
- Separate, functioning registration for Primavera leagues, Youth League, and the summer Primavera friendly tournament where applicable.
- Consistent youth and senior statistics, real names, and no accidental activation of unused vanilla Youth League helpers.

The intended counts and dates are FM27 behavior, not FM28 constants. Validate them against the new game's competition structure before changing anything.

## 4. Canonical files and publishing

| Purpose | FM27 location |
|---|---|
| Rules source in the repository | `FM27 – Italian Youth Revolution  Playable U23, U20 & U18 League.xml` |
| Workshop game payload | `Workshop/FM27 – Italian Youth Revolution  Playable U23, U20 & U18 League.fmf` |
| Optional competition logos | `Graphics/Italian Youth Revolution - Loghi Competizioni/` (`config.xml` maps new competition IDs) |
| Local Editor data | `Documents\Sports Interactive\Football Manager 27\editor data\` |
| Italian historical manual | `MANUALE_XML_PER_CHATGPT.md` |
| English operational manual | `MANUALE_XML_PER_CHATGPT_EN.md` |

The game uses the Editor-saved **`.fmf`**, not a raw XML file. After changing XML, open that exact file in the corresponding pre-game Editor, verify the rules, save the FMF, and start a **new** career. An Editor window that was already open can overwrite a newer XML with older in-memory rules; reload the changed XML before saving.

For FM27 the Steam Workshop app ID is `4530370` and the existing item ID is `3847441908`. The old `Aggiorna_FM27.vdf` and Fix61–82 upload scripts were archived outside the repository on 17 December 2026; recreate the manifest for a verified new FMF. Confirm the real content folder and FMF before publishing. Do not reuse the FM27 app or item ID for FM28 without checking it. The manuals and test XMLs are repository documentation, not Workshop game payload.

## 5. XML model and version-dependent IDs

Typical top-level structure:

```xml
<record>
  <record id="rule_group">...</record>
  <list id="files">
    <record>... file_type=nation ...</record>
    <record>... file_type=comp ...</record>
  </list>
  <list id="db_changes">...</list>
</record>
```

A `files/comp` entry for a competition replaces that competition's base rules. Do not add a stub for an unrelated UEFA competition merely to make a selector visible. Keep empty records in indexed lists: removing one changes all subsequent indexes.

The editor uses two forms of packed `large` IDs:

- Symmetric IDs, common for nations and some competitions: `large = DBID * 4294967297`, equivalent to `(DBID << 32) | DBID`.
- Asymmetric club/team and some competition IDs: the high and low 32-bit parts differ. Read the actual unique ID; do not generate a symmetric substitute.

An FM27 competition pointer commonly has this shape:

```xml
<record id="competition">
  <unsigned id="id" value="1668246896"/>
  <large id="competition" value="ACTUAL_UNIQUE_ID"/>
  <integer id="DBID" value="ACTUAL_DBID"/>
</record>
```

FM27 database IDs to locate in the target Editor; **revalidate all IDs and packed values in FM28**:

| Competition | FM27 DBID | Rule file / note |
|---|---:|---|
| Primavera 1 | `43344138` | `ita_u20_0`, 20 teams, playoff stage |
| Primavera 2 | `43344139` | `ita_u20_1`, 32 teams in two groups |
| U18 league | `43344143` | `ita_u18_0` |
| UEFA Youth League | `214404` | `youth_league`, `leag` + `chrt` + `cup ` |
| Viareggio | `43131832` | `coppa_internazionale` |
| Primavera Cup | `43344160` | `ita_u20_cup` |
| Primavera Super Cup | `43344161` | `ita_u20_super_cup` |
| Coppa Italia | `1301412` | `ita_cup` |
| Coppa Italia Serie C | `1301413` | `ita_c_cup` |

In the FM27 rule group, relevant squad-rule indexes included 24 for Viareggio and 27 for Primavera 1/2; 23 was a historical, unused Youth League reference after Fix59. Cup and Super Cup registration evolved into embedded rules. Read the actual target export rather than assigning an index because it appeared in an old guide.

## 6. Database copies, team pointers and affiliations

If a new custom competition has rules but no database object, the Editor can show **NO RECORD FOUND FOR `<DBID>`**. Creating a genuinely new object requires a database `COPY` change, renaming the new unique ID, a matching `files/comp` rule entry, and the appropriate `nation/competitions` reference. The FM27 `COPY` property is unsigned `1129271385`. Do this only when a new database object is truly required. The former split `uyl_domestic` was removed; the current Youth League champions path is a stage inside the Youth League itself.

An explicitly selected affiliate normally uses `get_specific_team` with the actual team pointer:

```xml
<record>
  <string id="id" value="get_specific_team"/>
  <record id="team">
    <unsigned id="id" value="1952801133"/>
    <large id="Ttea" value="ACTUAL_TEAM_UNIQUE_ID"/>
    <integer id="DBID" value="ACTUAL_TEAM_DBID"/>
  </record>
</record>
```

Do not add `reserve_type` or an ignore list to a known affiliate pointer without a separate reason and test. In FM27, reserve type `18` models an U20 and type `12` models an U18; they are not affiliation menu types. The Inter U23/U20/U18 setup and other parent-child links must be checked against their actual Editor records. Fix69 added 37 direct U20–U18 links and completed missing cities; Trento, Catania, and Crotone did not receive a new U20–U18 link in that data set.

In the ID-swap trial, the Editor shows Inter U20 as **C Team**, U23 as **B Team**, and U18 as **Third Club**. The value 5 displays as C Team; selecting Second Team and exporting produces value 8. The later names-and-competitions trial leaves affiliation and reputation unchanged for each ID. In affiliation patches (`property=1130456684`), `olvl/Cclu` identifies the original relationship to update.

**Reserve-cup registration can create a synthetic youth team (18 December 2026 test).** The author observed a synthetic Juventus U21 after Juventus was registered in the Premier Division International Cup U21: the game created a missing youth team for that reserve competition. Inspect explicit registrations before attributing a new U21 to affiliation settings. In the cup trial, two Zebre/Juventus entries were replaced with Arsenal and the Milan entry with Liverpool, both English top-division clubs. Check the actual generated teams and entrants in a new career. This is an observation in this setup, not a universal rule for every FM reserve competition.

## 7. Youth League rules and tested limits

Fix83 uses one competition with the following FM27 stages:

| Stage | Index | Current role |
|---|---|
| `leag` | 0 | 36-team league stage; six matchdays, 18 fixtures per matchday |
| `chrt` | 1 | Domestic champions path, three rounds |
| `cup ` | 2 | 32-team knockout stage |

The FM27 qualification plan has 22 places from the league stage and 10 from the champions path into the 32-team round. The historical working pattern is qualification **inside the same competition**: league `number_places`, champions-path `fate_actions`, then `get_qualified_teams` in the knockout stage. An earlier cross-competition Domestic → Youth League transfer did not fill the knockout stage in the reported career test. Do not recreate it as a presumed fix.

`dont_add_stage_if_not_enough_teams=true` skipped the stage in the author's test; it did not repair verification. Keep the current `false` values for the champions path and Youth League round of 32 unless a new isolated test proves a change. A temporary Editor shortage while qualifying stages remain unfinished is different from an absent stage in the career.

Fix83's league-stage selectors draw youth teams from Champions League qualifiers by nation and add Italian Primavera teams separately. The tested result is 34 matching parent clubs out of 36, including every non-Italian club. **The one-to-one mapping remains incomplete for Italy.** The old 26-team league description in the Italian manual belongs to Fix59 history.

The separate Youth League squad-registration sequence matters when porting:

| Fix | Finding or change |
|---|---|
| 59 | Removing the Youth League's forced `setup_date` allowed its independent registration in the author's test; a senior Juventus player did not acquire youth appearances. |
| 61 | Removed Monday constraints from the first registration window, retaining the 10 July–7 September template. The Inter U20 manual list was saved through Squad → Squad Registration → UEFA Youth League. The Portal confirmation could restore the staff's suggested list. |
| 62 | Removed `store_has_been_registered_for_players=true` and set `remove_if_no_valid_squad_selection_rules=false` for the period record to address a misleading “Unregistered” warning. |

The historic second window runs 11 December–5 February in the FM27 template. The correct FM28 window, setup behavior, age checks and eligibility after closure all require a new career test. Do not impose a 5 July Youth League setup date based on an old experiment.

## 8. Other FM27 components to preserve and retest

### Primavera leagues

Primavera 1 has 20 affiliates, a double round robin and a four-team playoff; the league champion comes from the playoff final. Primavera 2 has 32 teams in two geographic groups, with promotion to Primavera 1. Fix80 uses phase-name ID `20` for the Primavera 2 playoff final in both fixture and outcome records. FM27's ID values, league levels, and template dates may change in FM28.

### Youth cups

The Primavera Cup is DBID `43344160`. Its `type=cup` and national-cup priority were used to make the trophy count correctly in the author's FM27 test. Fix64 brought the draws forward; Fix79 addressed its second-season start; Fix81 retained the Cup registration list after loading the save. The Super Cup is DBID `43344161`, with separate registration and an Under-18 exemption. The former restriction on a player's majority of senior first-team appearances was removed from both cup registration blocks after it wrongly excluded youth players. Check first-season entrants, later-season winners, trophies, registration, and youth eligibility again in FM28.

### Viareggio and summer friendly tournament

Viareggio is a domestic cup in the FM27 database but invites U18 sides through its competition rules. Its DBID is `43131832`. Historically, selecting foreign reserves from unfinished leagues caused a draw-day failure; the Editor's `ignore_unfinished` behavior must be retested if the format changes. Do not force all Primavera 1 teams into Viareggio.

The summer Primavera tournament is a separate friendly competition for Primavera 1. Earlier fixes changed its schedule and added a dedicated squad list. Its fixtures, independent friendlies, list opening and closing, eligible players and annual recurrence need checking in the new game. An independent friendly outside the tournament is not automatically governed by the tournament registration list.

### Senior U23 sides and youth squads

Do not solve an U23 availability problem by deleting senior registrations wholesale. Earlier FM27 tests removed incompatible first-team appearance restrictions while preserving the Serie B/C registrations. The author reported success with selected U23 and regular clubs, but promotion to Serie B, further Serie D cases and every cup were not exhaustively tested. U20 and U18 affiliations must not create duplicate squads or move players out of the parent team's intended youth path.

For the FM27 2026/27 starting squads, the author used **1 January 2009** as the U18/U20 birth-year boundary. This is a season-specific setup, not an FM28 age constant. The archived test XML counted 719 direct U18 assignments and 888 direct U20 assignments, including 661 players born in 2008. Those are XML assignment counts, not proof of every subsequent career roster.

## 9. Editor errors and interpretation

| Editor symptom | What to investigate |
|---|---|
| No teams found for stage 0 | The stage cannot be built; inspect each selector and its selection date. |
| Not enough teams; missing X | A stage was built but its source list is short by X. Record the actual returned IDs, not only X. |
| More matches than the stage maximum | Fixture plan and stage match limits disagree. |
| Zero matchdays when 38 are expected | Check `number_dates` and the schedule records. |
| “X but should be Y” | X reflects the authored rule result; Y is the Editor's expected count. |
| No record found for a DBID | A referenced database object or its copy may be absent, or its ID may be wrong. |

Parsing XML proves only well-formed syntax. Editor rule verification proves rule acceptance under the Editor's checks. A saved FMF in a new career is needed to test actual participants, match schedules, squad registration and progression.

## 10. FM28 porting procedure

1. Start from the exact canonical Fix85 XML and this manual. Keep the old Italian chronology as reference for specific failures. Export FM28 vanilla Italian and UEFA rules before editing.
2. Build an FM28 ID map from the Editor: competition DBID and unique/`large`, parent and affiliate team IDs, stage IDs and indexes, squad-rule indexes, database properties, age categories and relevant enum values. Do not copy FM27 `orvs`, `svvs`, `version`, `rule_group_version`, `EdBr` or packed IDs blindly.
3. Import the old XML only if the FM28 Editor accepts it without changing unrelated rules. Otherwise rebuild by component: senior U23 pyramid; Primavera 1/2; youth cups; Viareggio; Youth League; summer tournament. Preserve indexed blank records and current competition boundaries.
4. For the Champions-to-Youth-League problem, first demonstrate 32 externally sourced youth affiliates if using the author's accepted intermediate approach, then account for four Italian affiliates; finally compare all 36 Youth League entries one by one to the 36 Champions clubs. Check the first season and subsequent seasons separately.
5. Apply one bounded XML change per trial. Parse the XML, compare a structural diff, reload that XML in the Editor, verify rules, save a new FMF, then start a new career. Never manually set a `verf` verified flag.
6. Test league and cup participation, fixture counts, youth versus senior teams, squad registration before and after each window, cup trophies, promotions, the Youth League champions path and knockout progression, and at least two season transitions. Record dates, club IDs, error text, screenshots, hashes and exact file names.
7. Publish only the Editor-saved, tested FMF for the new game. Update both manuals and release notes with proven findings; label an untested workaround as a hypothesis.

## 11. Short release history for diagnosis

| Release | Relevant finding |
|---|---|
| Fix29 | Primavera registration solution after earlier failed trials. |
| Fix59 | Independent Youth League squad registration worked in the author's test after removing the forced setup date. |
| Fix60 | Independent summer friendly tournament list; historical baseline, superseded. |
| Fix61–62 | Youth League registration window and “Unregistered” warning corrections. |
| Fix63–64 | Super Cup/Cup eligibility and Primavera Cup scheduling and registration work. |
| Fix65 and Fix69 | Playable U18 affiliates, initial youth assignments, direct U20–U18 links and city corrections. |
| Fix79–81 | Primavera Cup second-season start, Primavera 2 promotion final and Cup registration persistence. |
| Fix82 | Affiliate/squad corrections and 36-team Youth League six-match fixture plan. |
| Fix83 | Champions-linked Youth League selection for all 32 non-Italian clubs in the tested 2029/30 season; 34/36 parent clubs match overall. Italian U20 and U18 clubs are semi-professional. |
| Fix84 | Corrected 23 U20 parent affiliations, including Brescia U20 to Union Brescia. |
| Fix85 | New Youth League and Viareggio records; reported registration persistence after save and reload for these competitions and the national U18 league. |

For exact historic XML fragments, older hashes and rejected approaches, read [the Italian manual](MANUALE_XML_PER_CHATGPT.md) and [release notes](RELEASE_NOTES.md). Use those records to diagnose a specific problem, not to replace the current Fix90 baseline.

## Fix84 affiliation correction

The two complete affiliation list records (`property=1130456684`) still pointed to unrelated parent clubs for 23 Italian U20 clubs in Fix82/83. Later field patches in the XML named the intended parents, but the FM27 Editor showed the complete list taking effect. Fix84 changes those list references. Brescia U20 points to Union Brescia (DBID `2000478007`), and Union Brescia U18 remains linked to that U20 club. The author verified 7/7 rule sets and saved a new FMF on 18 December 2026; new-career behavior remains to be checked across multiple seasons.

## Fix85 registration persistence

Use the Editor export dated 18 December 2026 at 13:58 and the FMF saved at 13:55. The XML has 26 advanced rule files and 8,722 database changes; the Editor title shows 7/7 verified competition rule sets. The playable Youth League (DBID `2000590546`) retains three advanced stages and the playable Viareggio Tournament (DBID `2000590545`) has two. The original Youth League (DBID `214404`) has no advanced stages in this file. Do not copy the historical original Youth League stages back into Fix85. In the author's reported career test, registration for the Campionato Nazionale Allievi, Youth League and Viareggio remained functional after save and reload. The new competition logos are optional: copy `Graphics/Italian Youth Revolution - Loghi Competizioni/` into `Documents/Sports Interactive/Football Manager 27/graphics/logos/`, then reload the skin or restart the game.

## Fix87 — youth competition history (18 December 2026)

The final file starts from the author's `cambio storia.xml` export: 27 advanced rule files and 8,863 database changes. It preserves those changes, adds 247 targeted history patches and contains no temporary competitions. It maps historical results to created U20 clubs in Primavera 1 (61 references) and the Primavera Super Cup (21), and to created U18 clubs in Allievi A/B (52), the Allievi Super Cup (10) and Viareggio (103). The author's 54 Primavera Cup history years were audited and retained.

In the final export, both Allievi Super Cup `get_last_winner` selectors reference the Allievi championship `43344143`, followed by `get_registered_teams`. The author confirmed that the duplicate reference is intentional to obtain first and second place. The second XML selector still has `use_runner_up=false`; preserve the author's verified export and check actual participants in a new career if changing the rule later. Its fixture dates and match rules are unchanged. The national first-match date for the Champions League `1301394` is 8 September 2026.

The author verified all 7 competition rule sets and saved the FMF afterward. Final XML SHA-256: `cf71293d6becd11acd7c937bd794d6619dbfe3ffc9b11fbf31c9c17be07ef272`; Workshop FMF SHA-256: `d72eb819bcf4dab250f73342cd6b1399a73ef28560376d86ab7941dbdaa2f7d7`.
