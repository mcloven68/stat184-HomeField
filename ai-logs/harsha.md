# Harsha Seeram - AI use log

See [the shared log instructions](../ai-log.md). Number each conversation
sequentially and copy the entry template for additional conversations.

Project planning and the latest data-cleaning conversation are summarized
below; add share links when available.

### Conversation 1 - Extract MLB standings

- Link: Not available for this API session; no shareable transcript link was
  provided by the environment.
- Tool: Copilot SDK in VS Code
- Date: 2026-12-10
- Group member(s) who used it: Harsha Seeram
- What we asked for: Download and extract MLB standings into the project,
  document the work, and keep it on a separate branch.
- What we used, changed or rejected, and why: Preserved the official MLB Stats
  API JSON unchanged in `data/raw/`; added `R/clean_mlb_api.R` to write the
  separate `data/clean/mlb_standings_2026.csv`; and documented the source.
  Verified 30 unique team rows across six divisions and that every team's
  games played equals wins plus losses. Kept standings separate from game-level
  data because the payload does not provide one row per game.

### Conversation 2 - Add supplied home/away records

- Link: Not available for this API session; no shareable transcript link was
  provided by the environment.
- Tool: Copilot SDK in VS Code
- Date: 2026-12-10
- Group member(s) who used it: Harsha Seeram
- What we asked for: Preserve the provided `mlb_standings_2026.csv` data in
  the separate MLB branch.
- What we used, changed or rejected, and why: Copied the supplied CSV unchanged
  to `data/clean/mlb_home_away_records_2026.csv`, keeping it separate from the
  API-generated file because its schema includes home/away W-L records and does
  not include the API file's team IDs/division fields. Documented that its
  original source was not included. Verified 30 unique teams and reconciled
  overall wins/losses and winning percentages against home/away records.

### Conversation 3 - Clean MLB standings data

- Link: Not available for this API session; no shareable transcript link was
  provided by the environment.
- Tool: Copilot SDK in VS Code
- Date: 2026-12-10
- Group member(s) who used it: Harsha Seeram
- What we asked for: Clean `data/raw/mlb_standings_2026.csv` and save a reproducible
  cleaned version in the project.
- What we used, changed or rejected, and why: Implemented validation and
  cleaning in `R/clean_mlb.R`, writing one typed row per team to
  `data/clean/mlb_standings_2026_clean.csv`. Parsed home/away W-L records,
  derived game counts and home/away winning percentages, and checked row
  uniqueness and consistency against overall records. Kept the supplied input
  unchanged and documented that its original source was not provided.

## Entry template (copy for each additional conversation)

### Conversation N - Title

Link: TODO add share link or saved transcript
Tool: Claude
Date: 2026-12-03 to 2026-12-10
Group member(s) who used it: Harsha Seeram
What we asked for: A project outline, how to handle ties, and links to MLB team data.
What we used, changed or rejected, and why: Used the outline and code ideas, which the professor approved. Used the data links to find 2026 MLB team stats. Skipped the tie advice because MLB has no ties. I am doing the data collection and analysis myself.


### Conversation N - Title

- Link:
- Tool:
- Date:
- Group member(s) who used it:
- What we asked for:
- What we used, changed or rejected, and why:
