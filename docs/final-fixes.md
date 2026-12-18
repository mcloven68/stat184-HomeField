# Fixes for group review before any commit/push

- Replaced the stale report.docx with current source output; lock resolved.
- Removed report-simple.docx; only canonical report source/HTML/Word remain.
- Replaced corrupted question-mark separators with plain English.
- Added a compact raw EPL preview to Data and a visible left_join example.
- Clarified final-score missingness policy and its exclusion count.
- Added pre-filter NBA assertions for unique keys, complete schedule matches,
  completed status and available scores, before rows can disappear in filters.
- Exported six excluded NBA fixtures in data/clean/nba_excluded_games.csv.
  Saved schedule flags all six as neutral-site (London, Berlin, Mexico City
  and three Las Vegas fixtures). The Las Vegas final is excluded regardless
  of its source regular-season label. These checks do not verify provenance.
- Re-rendered Word/HTML successfully; statistical results CSV unchanged.
- Word restored canonical output and proper tables, but extra required
  preview/join/check evidence gives four pages. This is still outside the
  stated limit; approval or further content/layout choices are required.
  Tried Word TOC; omitted it to preserve the preferred compact layout. HTML
  TOC remains. Body text was not shrunk to force the page count.

Group tasks left untouched: source/terms verification, full AI conversation
records, individual contributions, access and submission. Teammates' AI logs
were not changed. No commits or pushes were made.
