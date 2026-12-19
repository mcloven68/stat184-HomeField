# Home Field: Home Win Percentages Across Four Sports

STAT 184 Section 004, Fall 2026. Aman Agrawal (NFL/combination), Ryan Loven
(Premier League/analysis), Blake Gray (NBA/graphics), Harsha Seeram
(MLB/write-up).

## Question and selected periods

How did team and league home win percentages vary, and were home wins more
likely than away wins? NFL 2025; NBA/Premier League 2025/26; MLB 2026.
Harsha manually exported MLB standings via Excel; saved 2026 API records
match all 30 teams (R/verify_mlb.R).
Home win percentage uses all completed home games, including draws/ties.
No causal effect of venue or fans is established.

## Written plan and implementation

1. Preserve saved raw inputs; verify sources, season and eligibility.
2. Validate scores/outcomes, missing values and game/team uniqueness.
3. Filter eligible games, rename columns and derive outcome flags.
4. Call summarise_home_records() on each game-level sport. Check home/away
   summary keys, unmatched teams and row counts before/after joins.
5. Align verified MLB standings with team-level records; bind team tables.
6. Calculate league rates as total home wins / total eligible games;
   describe team distributions with medians/IQRs.
7. Plot teams, distributions and league rates. Use all-game exact binomial
   95% intervals; test home vs away among decisive games with four-test Holm
   adjustment. Explain dependence, draws, unequal schedules and source limits.
8. Write interpretations and limitations, review figures/pagination, complete
   sources and AI records, and render HTML/Word before submission.

## Data sources and terms

Full file-level methods/date evidence are in [data/raw/README.md](data/raw/README.md).
Original download times were not recorded; the register clearly distinguishes
first repository evidence from actual retrieval dates.

| Data | Provider/source | Published license or terms |
|---|---|---|
| EPL 2025/26 | [DataHub / Football-Data.co.uk](https://datahub.io/football/english-premier-league) | Resource labeled ODC-PDDL-1.0 |
| NFL 2025 | [nflverse schedules / Lee Sharpe](https://nflreadr.nflverse.com/reference/load_schedules.html) | [nflverse CC BY 4.0 policy](https://github.com/nflverse) |
| NBA 2025/26 | [hoopR / SportsDataverse, upstream ESPN](https://hoopr.sportsdataverse.org/) | [Compilation CC BY 4.0; upstream terms separate](https://github.com/sportsdataverse/sportsdataverse-data/blob/main/DATA-USE.md) |
| MLB 2026 | [MLB standings](https://www.mlb.com/standings/) and saved API snapshot | [Provider terms; no open-data license claimed](https://www.mlb.com/official-information/terms-of-use) |

Harsha manually exported MLB through Excel. All 30 records match the saved
2026 API payload. Source notes explain the reproducible comparison and reuse
limitations. Instructor confirmation about unresolved sharing is still needed.

## Run and view

Open `stat184-HomeField.Rproj` in RStudio or Posit Cloud. Install R, Quarto,
`tidyverse`, `knitr`, `jsonlite`, and Python 3. Package loads belong in the report setup chunk.
Render from a fresh R session using saved inputs:

```sh
quarto render
```

The project post-render hook uses Python's standard library to repair Word
layout tables and style actual data tables. The current outputs are
[report.html](report.html) and [report.docx](report.docx). The old Word lock
is resolved; superseded review copies have been removed. Plots are in
figures/ and full results in data/clean/analysis_results.csv.

## Files

- report.qmd: report, visible orchestration code and figures/tables.
- R/clean_*.R: four cleaners; R/functions.R: common summaries/MLB helpers.
- R/combine_data.R: team/league combination; R/analysis.R: intervals/tests.
- R/graphics.R: plots and PNG exports; R/export_diagnostics.R: audit evidence.
- R/run_pipeline.R: processing order; R/report_tables.R: display tables.
- R/clean_mlb_api.R: optional supplementary standings extractor.
- R/verify_mlb.R: compares the analysis CSV with saved API home/away splits.
- R/download_nba.R: reconstruction of the method in Blake's log; not the recovered original.
- docs/report-style.docx: Word layout reference.
- R/summarise_premier_league.R: optional personal checking workflow.
- data/raw/: originals; data/clean/: reproducible derived files.
- docs/data-checks.txt: row counts, missingness and cleaned previews.
- docs/package-references.txt: generated package citations.
- docs/project-checklist.md: remaining submission checks.

## AI and collaboration

Every member must complete their own full conversation links/transcripts in
[ai-logs/](ai-logs/). [ai-log.md](ai-log.md) is an optional index.
Other adapted code sources must also be documented; confirmation pending.
Develop on individual branches and review before merging. Each member needs
at least three meaningful commits on two different days.
Final deadline: December 18, 2026, 11:59 PM. Target 2-3 report pages;
verify Word pagination or obtain instructor permission for extra space.


## Review and organization

The canonical report files are report.qmd, report.html and report.docx.
See docs/project-checklist.md for remaining requirements and
 docs/final-fixes.md for this review's exact changes and outstanding issues.
R/summarise_premier_league.R remains an optional personal checking script;
figures/team_home_win_percentages.png is the complete supplementary chart.

Word is now three pages, verified in Word after the final render. Title and
vertical margins were compacted; body text size is unchanged. Two tables,
three figures and visible checks remain. HTML has a TOC; Word uses the
preferred short layout without one. Published source terms are documented;
unresolved sharing permissions, unrecorded retrieval dates, complete AI
accounting and final group review remain outstanding. Consult
docs/project-checklist.md before submission.
