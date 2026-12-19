# Ryan Loven - AI use log

See [the shared log instructions](../ai-log.md). Number each conversation
sequentially and copy the entry template for additional conversations.

## Conversation 1 — Project scaffold

- Transcript: [Saved original prompts and responses](transcripts/ryan-codex-conversation.md).
  The export records its coverage cutoff; later project conversations must also
  be retained if used.
- Tool: OpenAI Codex
- Date: 2026-12-03
- Group member(s) who used it: Ryan Loven
- What we asked for: Review the rubric and proposal, plan a repository
  baseline, and create placeholders on a separate branch after approval.
- What we used, changed or rejected, and why: Used a Quarto report scaffold,
  file structure, role assignments, and rubric checklist. Retained draws/ties
  in the home win percentage denominator following Ryan's clarification.
  Deferred data collection, statistical results, team-type definitions, and
  fan-attendance claims. Group review and render verification remain pending.

Follow-up: Split AI documentation into individual logs to accommodate
multiple conversations per person and reduce simultaneous edits.

Follow-up (2026-12-08): Asked Codex to complete the Premier League cleaning
script using my short section-comment style and the project requirements.
Used explicit date parsing, missingness and fixture checks, descriptive
column names, outcome indicators that retain draws, and row-count checks.
Codex ran the script against the saved CSV: all 380 games were retained and
all validation checks passed. Personal review and report integration remain
pending; team summaries, the shared function, and joins are later steps.


Follow-up (2026-12-10): Asked Codex to create a Premier League summary
script with the same short explanatory section comments as the cleaning
script. Used league outcome counts, home and away team summaries, a checked
join of team records, and descriptive statistics for team home win
percentages. Draws remain in all win-percentage denominators. Team types,
hypothesis tests, and cross-sport comparisons are still pending.
Codex ran the cleaning and summary scripts together in R; checks confirmed
380 games, 20 joined team records, and no unmatched teams. The league
outcome totals matched the cleaned data. R emitted locale startup warnings
but no script errors. Report integration remains pending.

Follow-up (2026-12-10): Asked Codex to move common summary calculations
into R/functions.R and make the personal Premier League script call the
shared function. Updated the combine-data comments to explain its input
columns and returned tables. Verified the Premier League results match
the previous script, checked a synthetic no-draw league and combined input,
and confirmed missing outcomes and duplicate games stop for review.
The synthetic checks are development checks, not actual second-sport data
or fulfillment of the rubric's repeated-use requirement in the final report.

## Entry template (copy for each additional conversation)

### Conversation N - Title

- Link:
- Tool:
- Date:
- Group member(s) who used it:
- What we asked for:
- What we used, changed or rejected, and why:


Follow-up (2026-12-17): Approved team/league home win comparisons, all-game
binomial confidence intervals, and decisive-game one-sided home/away tests
with Holm adjustment. Codex implemented shared team-level combination,
aligned provisional MLB records, analysis, exported figures and a report.
MLB exact source/season and all redistribution terms remain pending.
Conversation share link or full transcript is still required. No causal
venue effect is established by these observational calculations.

Verification: Quarto executed the full pipeline and rendered HTML/Word;
standalone figures were visually inspected. Outcome totals, intervals and
Holm adjustments were checked. Initial Word layouts exceeded three pages;
the report was shortened. A hidden Word PDF-export check stalled and locked
report.docx; automatic approval rejected terminating that process without
proof that unsaved work was safe. Latest Word output is report-review.docx.
Final pagination and replacement of the older report.docx remain pending.

Follow-up: Asked Codex to improve report readability, Word table borders,
wrapping, figure sizes/titles, and statistical interpretation. Corrected
missing table style in Word reference and added HTML table styling.
Newest review file is report-polished.docx. MLB remains provisional; page
limit requires final review and is not claimed satisfied.

Follow-up: Requested explicit Research question and Final result sections.
Codex added the question, defined the denominator, and summarized observed
league ranking separately from statistical home/away evidence. MLB remains
provisional; no causal or formal between-sport difference claim is made.


Follow-up: Requested a full rubric-led report revision using supplied detailed
instructions. Codex reread the final PDF, restored the nine section order,
added visible operations/checks/tests, a statistical table, expanded data
and AI disclosures, and a compact extreme-team figure while retaining the
complete comparison. It identified nested Word layout-table styling as a
rendering issue and added a standard-library Python post-render repair.
HTML screenshots showed proper tables and no horizontal overflow; Word
read-only inspection found three data tables and five pages. Full Word-page
visual inspection was unavailable; the older report.docx remains locked.
Analysis results matched the previous CSV byte-for-byte. Source/terms and
AI transcript gaps remain. No automatic commit or push was authorized.

Follow-up: Requested return to the simpler report-updated style. Codex
shortened prose and code examples, retained the explicit question/final
result, two core tables, three compact figures and essential methods/checks.
Removed Word TOC to match the preferred earlier draft (HTML TOC retained).
Source/AI gaps and final page count still require review. No results changed.

Final simple-draft check: Word reports three pages after tightening spacing
without reducing the body text size. Two tables and three figures remain;
analysis-results CSV is unchanged. Latest output: report-simple.docx.

Follow-up: Requested a repository-wide organization/duplicate cleanup. Codex
compared file hashes and MLB records, retained the unchanged canonical raw
MLB input, removed redundant copies/obsolete drafts/stale screenshots,
consolidated documentation, and removed duplicated NBA season aggregation.
The older report.docx remains locked and was not terminated or removed.

Follow-up: Authorized fixes except group source/AI/contribution work.
Updated canonical report, raw preview/join evidence, encoding and missingness
explanations. Audited six NBA exclusions against saved schedule, added
validation/export. Re-rendered outputs and preserved statistical results.
Canonical Word now exists; added evidence gives four pages, still pending
length resolution. No commits/pushes or teammates' log edits performed.

Follow-up: Authorized fixes directly on main. Codex added reproducible saved
MLB record verification, documented manual Excel collection, corrected AI
disclosure and labels, removed redundant/unused code and data, supplied a
clearly labeled reconstructed NBA acquisition script, and rerendered reports.
Word verified as three pages after compact title/margins; body text unchanged.
Underlying statistical values preserved. Missing AI/source details not invented.
No commit or push in this pass; full conversation link/transcript still needed.


Export note (2026-12-18): Exported original user/visible-assistant messages
from the local session history, including inherited history. The file records
the export cutoff; later project discussion must be added in a later export.
No reconstructed or paraphrased messages were substituted. Tool payloads,
private reasoning and system/developer instructions are excluded.
