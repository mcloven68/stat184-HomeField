# Owner: Harsha Seeram
# Cleans the supplied team-level MLB standings and home/away records.
# This input is not game-level data and is not suitable for game-ID checks.

input_path <- "data/raw/mlb_standings_2026.csv"
output_path <- "data/clean/mlb_standings_2026_clean.csv"

if (!file.exists(input_path)) {
  stop("Could not find input file: ", input_path)
}

mlb_raw <- read.csv(
  input_path,
  stringsAsFactors = FALSE,
  check.names = FALSE
)

required_columns <- c("team", "w", "l", "pct", "home", "away")
missing_columns <- setdiff(required_columns, names(mlb_raw))
if (length(missing_columns) > 0) {
  stop("Missing required columns: ", paste(missing_columns, collapse = ", "))
}

mlb_selected <- mlb_raw[required_columns]
mlb_selected$team <- trimws(mlb_selected$team)
if (anyNA(mlb_selected$team) || any(!nzchar(mlb_selected$team))) {
  stop("Team names must be present and non-empty")
}
if (anyDuplicated(mlb_selected$team)) {
  stop("Input contains duplicate team names")
}


wins <- parse_count(mlb_selected$w, "w")
losses <- parse_count(mlb_selected$l, "l")
winning_percentage <- suppressWarnings(as.numeric(mlb_selected$pct))
if (anyNA(winning_percentage) || any(!is.finite(winning_percentage)) ||
    any(winning_percentage < 0 | winning_percentage > 1)) {
  stop("Column pct must contain numeric percentages between 0 and 1")
}

home_record <- parse_record(mlb_selected$home, "home")
away_record <- parse_record(mlb_selected$away, "away")
games_played <- wins + losses
home_games <- home_record$wins + home_record$losses
away_games <- away_record$wins + away_record$losses

if (any(games_played <= 0) || any(home_games <= 0) || any(away_games <= 0)) {
  stop("Overall, home, and away game counts must be greater than zero")
}
if (any(wins != home_record$wins + away_record$wins) ||
    any(losses != home_record$losses + away_record$losses)) {
  stop("Overall wins/losses do not match the home and away records")
}
if (any(games_played != home_games + away_games)) {
  stop("Overall games played do not match the home and away records")
}
if (any(round(wins / games_played, 3) != round(winning_percentage, 3))) {
  stop("Column pct does not match wins divided by games played")
}

mlb_standings_clean <- data.frame(
  season = rep(2026L, nrow(mlb_selected)),
  team = mlb_selected$team,
  games_played = games_played,
  wins = wins,
  losses = losses,
  winning_percentage = winning_percentage,
  home_games = home_games,
  home_wins = home_record$wins,
  home_losses = home_record$losses,
  home_win_percentage = home_record$wins / home_games,
  away_games = away_games,
  away_wins = away_record$wins,
  away_losses = away_record$losses,
  away_win_percentage = away_record$wins / away_games,
  stringsAsFactors = FALSE
)

dir.create(dirname(output_path), recursive = TRUE, showWarnings = FALSE)
write.csv(mlb_standings_clean, output_path, row.names = FALSE)

message(
  "Cleaned ", nrow(mlb_standings_clean), " team rows; wrote ", output_path
)
