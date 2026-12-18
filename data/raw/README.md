# Saved original inputs

Keep downloaded originals unchanged. Data acquisition is separate from report-
time cleaning; the report reads saved files without network access.

| File | Season and unit | Source status |
|---|---|---|
| `premier_league_2025_26.csv` | 2025/26, match | https://datahub.io/football/english-premier-league; page lists ODC-PDDL; downloaded by Ryan, exact retrieval date pending |
| `nfl_schedules_2025.csv` | 2025, game | `nflreadr::load_schedules(2025)`, acquisition code `R/download_nfl.R`; retrieval and underlying data terms pending |
| `nba_team_box_2026.csv` | 2025/26, team-game | Proposed hoopR/ESPN provider; exact acquisition code, retrieval and terms pending |
| `nba_schedule_2026.csv` | 2025/26, game | Schedule with neutral-site flag; exact acquisition code, retrieval and terms pending |
| `mlb_standings_2026.csv` | Reported 2026, team | Supplied team-level CSV; reported as MLB.com data, but exact URL, season verification, retrieval method and terms are pending. It is the report's canonical MLB input. |
| `mlb_standings_2026.json` | 2026 regular season, team within division | Official MLB Stats API payload: https://statsapi.mlb.com/api/v1/standings?leagueId=103,104&season=2026&standingsTypes=regularSeason&hydrate=division ; downloaded 2026-12-10 with `curl -L --fail`. This is a supplementary standings source, not game-level data. |

The API payload states: "Copyright 2026 MLB Advanced Media, L.P. Use of any
content on this page acknowledges agreement to the terms posted here
http://gdx.mlb.com/components/copyright.txt". Its values include counts for
wins, losses, and games played; winning percentage; games back; runs scored
and allowed; run differential; streak; and division/league ranks. It contains
the American and National League regular-season standings requested by the
API call.

The MLB analysis input remains provisional. Its original source was not
provided, and the API snapshot is not substituted for it because the report's
home/away analysis depends on the supplied file's home/away records.
