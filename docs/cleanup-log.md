# Repository cleanup

## Removed after verification

- mlb_standings_2026.csv and data/mlb_standings_2026.csv: byte-identical to
  retained data/raw/mlb_standings_2026.csv.
- data/clean/mlb_home_away_records_2026.csv: identical team records after
  row-order normalization; not used by report. Raw original retained.
- report-review.docx, report-polished.docx, report-refined.docx,
  report-updated.docx: superseded drafts; current report-simple.docx retained.
- docs/layout-review/: stale, reproducible inspection screenshots.
- docs/reflection-template.md: obsolete template from earlier instructions.
- data/clean/nba_season_2025.csv and duplicated aggregation: shared
  league_summary.csv is now the authoritative summary for all sports.

## Organized

- NBA cleaned game export renamed nba_games_2025_26.csv to identify its season.
- README consolidated; conflicting old output instructions removed.
- Raw/clean data guides and checklist aligned with current files.
- Duplicate .quarto ignore entry removed.
- Personal Premier League script retained: optional inspection, not duplicate data.
- Full/selected team figures retained: distinct supplementary/report purposes.
- AI log index and individual logs retained: navigation versus actual records.

## Final output status

The lock resolved. report.docx was regenerated from current report.qmd;
report-simple.docx was removed. Only canonical report source/HTML/Word remain.
See docs/final-fixes.md for latest verification and length limitation.
