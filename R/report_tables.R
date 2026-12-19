# Related fields are grouped; names match the saved cleaned tables.
variable_table <- tribble(
  ~Variable, ~Type, ~Units, ~Meaning,
  "sport / season / team", "Text", "Labels", "League, period, team",
  "game_id / game_date", "Text/date", "ID/date", "Unique game; date",
  "home_team / away_team", "Text", "Names", "Designated teams",
  "home_score / away_score", "Numeric", "Goals/points", "Final game scores",
  "result; home_win / draw", "Text/logical", "H,D,A; T/F", "Game outcome",
  "home/away games, wins, draws, losses", "Integer", "Games", "Venue outcome counts",
  "home_win_pct / away_win_pct", "Numeric", "%", "100 x wins / games"
)
summary_display <- league_summary |>
  mutate(sport = if_else(sport == "MLB", "MLB", sport)) |>
  select(League = sport, Games = games, `Home (%)` = home_win_pct,
         `Draw (%)` = draw_pct, `Median (%)` = median_pct,
         `IQR (pp)` = iqr_pct)
