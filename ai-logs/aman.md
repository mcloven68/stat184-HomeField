# Aman Agrawal - AI use log

Link: No link. Told Copilot to "merge everything to main"
Tool: GitHub Copilot
Date: 2026-12-17 (pushed as commit bebe97e)
Group member(s) who used it: Aman Agrawal
What we asked for: Help merging the group's branches into main, including Harsha's MLB standings extraction branch.
What we used, changed or rejected, and why: Used Copilot's merge of Harsha's MLB branch. It added R/clean_mlb_api.R, the saved MLB Stats API JSON, the MLB clean files, and updates to the README, data READMEs, Harsha's log and report.qmd. I kept the merge because it brought the MLB work into main without changing the analysis input. The merge edited report.qmd after the last render, so report.html and report.docx were out of date.

Link: https://claude.ai/share/2f059c5a-a311-4c66-acb0-f390cf48cd61
Tool: Claude
Date: 2026-12-18
Group member(s) who used it: Aman Agrawal
What we asked for: Review everything I committed and check whether the repository meets the project requirements, first using our README and checklist, then using the Report Instructions document.
What we used, changed or rejected, and why: Claude cloned the repository, listed my commits and checked my NFL numbers by rerunning the filters on the raw CSV (265 games, 142 home wins, 1 tie, 53.6%), which matched our results file. It compared the MLB CSV to the official MLB Stats API file and found all 30 teams' home/away records match, so we can cite the API as verification. It listed gaps against the instructions: missing AI share links, Harsha's commits all on one day, missing NBA download code, unfinished data terms, the report being over 3 pages, stale rendered files, unused code chunks, a missing source caption on the narrative graphic, and the Python post-render hook. I am using this list to plan the final fixes. Each fix will still be checked by me and the group before we commit it.
