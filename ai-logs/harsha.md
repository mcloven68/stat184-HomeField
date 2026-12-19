# Harsha Seeram - AI use log

See [the shared log instructions](../ai-log.md). Number each conversation
sequentially and copy the entry template for additional conversations.

## Combined transcript

- Link: [All four AI conversations](transcripts/harsha-all-conversations.md)

## Conversation 1 - Project outline and MLB data sources

- Link: [Full Claude conversation transcript](transcripts/harsha-claude-full-transcript.md)
- Earlier transcript copy: [Claude conversation transcript](transcripts/harsha-conversation-1.md)
- Tool: Claude
- Date: 2026-12-03 to 2026-12-18
- Group member(s) who used it: Harsha Seeram
- What we asked for: A project outline, advice on ties, credible team-level
  MLB data sources, and help putting the data on the correct Git branch.
- What we used, changed or rejected, and why: Used the project outline and
  MLB data-source suggestions with the professor's approval. Did the MLB
  analysis independently; tie guidance was not needed because MLB has no ties.
  Used the Git instructions to put the data on `Harsha-Branch`.

## Conversation 2 - MLB CSV data check and Git help

- Link: [Full Claude conversation transcript](transcripts/harsha-mlb-csv-data-check.md)
- Tool: Claude
- Date: 2026-12-10
- Group member(s) who used it: Harsha Seeram
- What we asked for: Check the 2026 MLB team data CSV for consistency and
  explain how to put the file on the correct branch.
- What we used, changed or rejected, and why: Used the CSV consistency check
  and Git instructions to move the data to `Harsha-Branch`; no statistical
  analysis or data-cleaning code was requested in this conversation.

## Conversation 3 - Clean MLB standings data

- Link: [Full Copilot conversation transcript](transcripts/harsha-copilot-clean-mlb-transcript.md)
- Tool: Copilot SDK in VS Code
- Date: 2026-12-10
- Group member(s) who used it: Harsha Seeram
- What we asked for: Clean `data/mlb_standings_2026.csv` and save a reproducible
  cleaned version in the project.
- What we used, changed or rejected, and why: Implemented validation and
  cleaning in `R/clean_mlb.R`, writing one typed row per team to
  `data/clean/mlb_standings_2026_clean.csv`. Parsed home/away W-L records,
  derived game counts and home/away winning percentages, and checked row
  uniqueness and consistency against overall records. Kept the supplied input
  unchanged and documented that its original source was not provided.

## Conversation 4 - MLB data source and commit

- Link: [Copilot conversation transcript](transcripts/harsha-copilot-commit-branch.md)
- Tool: Copilot SDK in VS Code
- Date: 2026-12-18
- Group member(s) who used it: Harsha Seeram
- What we asked for: How to commit the MLB standings source and CSV, and
  whether the commit was on the correct branch.
- What we used, changed or rejected, and why: Clarified that the MLB standings
  URL is a webpage and Git commits the local CSV, not the URL. Checked the
  repository and confirmed `data/clean/mlb_home_away_records_2026.csv` was
  already committed in `8bf9ef2` on `Harsha-Branch`, which was up to date with
  `origin/Harsha-Branch`. No code or data changes were made in this
  conversation.

## Earlier activity details retained from main

These entries preserve the extraction and file-handling details already on
main. They are activities within the Copilot session linked under
Conversation 3, not additional claimed conversations. Historical paths
below describe the work at the time.

### API extraction activity

- Link: [Copilot extraction and cleaning transcript](transcripts/harsha-copilot-clean-mlb-transcript.md)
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

### Supplied home/away records activity

- Link: [Copilot extraction and cleaning transcript](transcripts/harsha-copilot-clean-mlb-transcript.md)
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

## Entry template (copy for each additional conversation)

- Link:
- Tool:
- Date:
- Group member(s) who used it:
- What we asked for:
- What we used, changed or rejected, and why:
