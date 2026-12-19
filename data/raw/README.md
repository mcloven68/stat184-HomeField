# Data provenance and source terms

Reviewed 2026-12-18. Originals remain unchanged; the report reads saved files.
"Saved by" below is the earliest repository evidence, not an invented download
date. Original retrieval dates were not recorded unless explicitly stated.

| Files | Season / observation | Collector and acquisition | Date evidence |
|---|---|---|---|
| premier_league_2025_26.csv | 2025/26; match | Ryan downloaded DataHub's season-2526 CSV, based on Football-Data.co.uk | Saved by 2026-12-08; original download time unrecorded |
| nfl_schedules_2025.csv | 2025; game | Aman used nflreadr::load_schedules(2025); schedules maintained by Lee Sharpe/nflverse; code R/download_nfl.R | Saved by 2026-12-08; original download time unrecorded |
| nba_team_box_2026.csv; nba_schedule_2026.csv | 2025/26; team-game / game | Blake used hoopR::load_nba_team_box(2026) and load_nba_schedule(2026); SportsDataverse/ESPN data | Saved by 2026-12-08; original download time unrecorded |
| mlb_standings_2026.csv | 2026; team | Harsha copied MLB.com standings into Excel and exported CSV | Saved by 2026-12-10; exact collection time unrecorded |
| mlb_standings_2026.json | 2026; team within division | Saved MLB Stats API response; earlier collection log records curl -L --fail | Collection documentation states 2026-12-10 |

## EPL

Source: [DataHub English Premier League](https://datahub.io/football/english-premier-league).
Resource: https://datahub.io/football/english-premier-league/_r/-/season-2526.csv .
Original provider: https://www.football-data.co.uk/ .
DataHub labels this resource **ODC-PDDL-1.0**:
https://opendatacommons.org/licenses/pddl/1-0/ . We credit both providers.
Our original download is retained; cleaning verifies 380 matches and 20 teams.

## NFL

Source/function: https://nflreadr.nflverse.com/reference/load_schedules.html .
The function documents schedules as maintained by Lee Sharpe; underlying
repository: https://github.com/nflverse/nfldata .
The nflverse organization describes its data licensing at
https://github.com/nflverse ; its general data license is **CC BY 4.0**:
https://github.com/nflverse/nflverse-data/blob/main/LICENSE.md .
Credit: Data: nflverse; schedules maintained by Lee Sharpe. We filtered
regular-season, home-site completed games and derived outcome variables.
Package software licenses are separate from data rights.

## NBA

Source: SportsDataverse hoopR, upstream ESPN. Loader references:
https://hoopr.sportsdataverse.org/reference/load_nba_team_box.html and
https://hoopr.sportsdataverse.org/reference/load_nba_schedule.html .
SportsDataverse's published data-use statement is
https://github.com/sportsdataverse/sportsdataverse-data/blob/main/DATA-USE.md .
It licenses the compilation/processing as **CC BY 4.0**, while upstream
provider terms remain separate. Academic use and noncommercial derived
work are described there; it recommends linking release assets rather than
re-hosting bulk data. This is not an unrestricted license to all ESPN data.
Credit: Data: SportsDataverse (sportsdataverse.org), CC BY 4.0; upstream ESPN.
We selected regular-season home rows, joined venue flags, and excluded
neutral venues. R/download_nba.R reconstructs the method in Blake's log;
it is not the recovered original and is not run during report rendering.

## MLB

Original source: https://www.mlb.com/standings/ . Harsha confirms manual
copying into Excel followed by CSV export. The stored API comparison source:
https://statsapi.mlb.com/api/v1/standings?leagueId=103,104&season=2026&standingsTypes=regularSeason&hydrate=division .
R/verify_mlb.R verifies all 30 overall/home/away records and the saved API
season; Diamondbacks maps to D-backs and other full names to unique nicknames.
Evidence: data/clean/mlb_verification.csv. This is saved-file agreement,
not a fresh independent download. No game rows are invented from standings.

MLB publishes restrictive reuse terms; repository redistribution needs instructor confirmation.
Terms: https://www.mlb.com/official-information/terms-of-use .
The API snapshot itself points to http://gdx.mlb.com/components/copyright.txt .
No open-data license or redistribution permission is claimed here.

## Scope and reproducibility

NFL/NBA exclude identified neutral venues; MLB standings cannot isolate
those fixtures. Draws/ties stay in descriptive denominators. No downloaded
file is altered manually during cleaning. Full provenance is retained here
rather than replacing unknown collection dates with Git commit dates.
Consult the instructor about unresolved redistribution before final submission,
as required by the assignment; adding attribution alone is not permission.
