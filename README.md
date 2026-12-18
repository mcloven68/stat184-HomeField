# Home Field: Home Win Percentages Across Four Sports

STAT 184 Section 004, Fall 2026. Aman Agrawal (NFL/combination), Ryan Loven
(Premier League/analysis), Blake Gray (NBA/graphics), Harsha Seeram
(MLB/write-up).

## Question and selected periods

How did team and league home win percentages vary, and were home wins more
likely than away wins? NFL 2025; NBA/Premier League 2025/26; MLB 2026.
MLB source/season is **provisional** pending the exact MLB.com source.
Home win percentage uses all completed home games, including draws/ties.
No causal effect of venue or fans is established.

## Written plan and implementation

1. Preserve saved raw inputs; verify sources, season and eligibility.
2. Validate scores/outcomes, missing values and game/team uniqueness.
3. Filter eligible games, rename columns and derive outcome flags.
4. Call summarise_home_records() on each game-level sport. Check home/away
   summary keys, unmatched teams and row counts before/after joins.
5. Align provisional MLB standings with team-level records; bind team tables.
6. Calculate league rates as total home wins / total eligible games;
   describe team distributions with medians/IQRs.
7. Plot teams, distributions and league rates. Use all-game exact binomial
   95% intervals; test home vs away among decisive games with four-test Holm
   adjustment. Explain dependence, draws, unequal schedules and source limits.
8. Write interpretations and limitations, review figures/pagination, complete
   sources and AI records, and render HTML/Word before submission.

## Data sources

Actual file-level provenance and pending verification are recorded in
[data/raw/README.md](data/raw/README.md). Candidate providers:

- Premier League: https://datahub.io/football/english-premier-league ; page
  lists ODC-PDDL, confirm terms for saved resource.
- NFL: nflreadr schedules, acquisition in R/download_nfl.R; underlying data
  terms/retrieval date pending.
- NBA: proposed hoopR/ESPN box and schedule inputs; original acquisition code,
  retrieval details and underlying data terms pending.
- MLB analysis input: the supplied team-level CSV, reported as MLB.com data;
  exact URL, season and terms pending.
- MLB supplementary input: the official Stats API JSON snapshot. Its URL,
  retrieval date, and stated copyright notice are recorded in
  [data/raw/README.md](data/raw/README.md); it is not used in the analysis.

Do not represent these unresolved terms or MLB provenance as verified.
The unchanged canonical MLB input is data/raw/mlb_standings_2026.csv.

## Run and view

Open `stat184-HomeField.Rproj` in RStudio or Posit Cloud. Install R, Quarto,
`tidyverse`, `knitr`, and Python 3. Install `jsonlite` if running the
supplementary API extractor. Package loads belong in the report setup chunk.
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
- R/clean_mlb_api.R: optional cleaner for the saved official MLB API payload.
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

The additional raw preview/join evidence brings Word to four pages. Length
approval or additional editing is needed before submission; no permission
has been assumed. HTML retains its TOC; Word uses the preferred compact
layout without one. Source verification and complete AI records remain
with the group.
