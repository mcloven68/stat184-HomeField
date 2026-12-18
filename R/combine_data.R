# Owner: Aman Agrawal; analysis: Ryan Loven
# Run all cleaning scripts and load functions.R before this script.

# Calls the same function on each game-level sport, keeping draws in counts
nfl_summaries <- summarise_home_records(games_nfl)
nba_summaries <- summarise_home_records(nba_games)
prem_summaries <- summarise_home_records(games_premier_league)

# Converts the provisional MLB standings to the same team-level columns
# No individual baseball games are invented from team totals.
mlb_team_summary <- mlb_standings_clean |>
  transmute(
    sport = "MLB", season = as.character(season), team,
    home_games, home_wins, home_draws = 0L, home_losses,
    home_win_pct = 100 * home_wins / home_games,
    away_games, away_wins, away_draws = 0L, away_losses,
    away_win_pct = 100 * away_wins / away_games,
    home_away_gap_pp = home_win_pct - away_win_pct
  )

# Stacks team summaries rather than mixing game rows with standings rows
team_summary <- bind_rows(
  nfl_summaries$team_summary, nba_summaries$team_summary,
  prem_summaries$team_summary, mlb_team_summary
)
stopifnot(!anyDuplicated(team_summary[c("sport", "season", "team")]))

# Adds records from home teams only so each game counts once at league level
league_summary <- team_summary |>
  group_by(sport, season) |>
  summarise(
    teams = n(), games = sum(home_games), home_wins = sum(home_wins),
    draws = sum(home_draws), away_wins = sum(home_losses),
    home_win_pct = 100 * home_wins / games,
    away_win_pct = 100 * away_wins / games,
    draw_pct = 100 * draws / games,
    .groups = "drop"
  )
# Team distribution statistics use team percentages, not the league total.
team_statistics <- team_summary |>
  group_by(sport) |>
  summarise(median_pct = median(home_win_pct),
            iqr_pct = IQR(home_win_pct), .groups = "drop")
league_summary <- league_summary |>
  left_join(team_statistics, by = "sport")
stopifnot(nrow(league_summary) == 4)

# Keeps all home-away join diagnostics available for the report
join_checks <- bind_rows(
  NFL = nfl_summaries$join_checks, NBA = nba_summaries$join_checks,
  EPL = prem_summaries$join_checks, .id = "sport"
)
join_row_counts <- bind_rows(
  NFL = nfl_summaries$join_row_counts,
  NBA = nba_summaries$join_row_counts,
  EPL = prem_summaries$join_row_counts, .id = "sport"
)
write_csv(team_summary, "data/clean/team_summary.csv")
write_csv(league_summary, "data/clean/league_summary.csv")
