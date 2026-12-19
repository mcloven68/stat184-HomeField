# Main-branch fixes for review

- Added R/verify_mlb.R: all 30 manually exported team records agree with
  saved API overall/home/away splits and year 2026; unique name mapping
  includes Diamondbacks/D-backs. Audit saved to data/clean/mlb_verification.csv.
- Recorded the confirmed website -> Excel -> CSV collection method and original
  MLB URL; removed outdated unsupported-source/provisional result labels.
- Corrected report AI section for Blake/Harsha; did not invent missing records.
- Added protected R/download_nba.R reconstructing Blake's documented method;
  original acquisition code/dates have not been recovered. It is not executed
  during report rendering and refuses to overwrite saved raw snapshots.
- Removed unused demonstration objects/unused statistical display-table object.
- Removed redundant MLB home/away copy after record comparison. Distinct raw
  JSON/API standings extract retained as verification evidence.
- Regenerated report.docx/report.html, all plots and diagnostics on main.
- Word verified: three pages, two native tables. Compact title and 0.5-inch
  vertical margins; body text size unchanged. Three report figures remain.
- Exact CSV values, tests, intervals and Holm adjustments unchanged.

Remaining group actions: confirm source collection dates/underlying data terms,
complete Ryan's conversation link/transcript and Aman's Copilot merge record,
confirm all AI use accounted for, review outputs, verify access and submit.
Full Word-page visual review remains with the group; structural/page checks
were performed. No commit or push was made.


## Source/transcript follow-up

- Researched primary-source license/terms pages and completed the source register
  and README links, attribution and date evidence without inventing timestamps.
- Saved Ryan's original user/visible-assistant messages from paginated local
  history to ai-logs/transcripts/ryan-codex-conversation.md and linked the log.
- Clarified NBA compilation licensing versus upstream rights; instructor
  confirmation about unresolved data sharing remains necessary.
- Per user direction, no Aman merge transcript was added. This is a group
  exception decision, not a claim of full all-conversation rubric compliance.
- Conclusion now explicitly includes MLB in the significant home/away results.
