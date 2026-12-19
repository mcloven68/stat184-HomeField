# Checks the manually exported CSV against the saved 2026 API snapshot.
# This verifies agreement of saved records, not a new live download.
mlb_api_raw <- fromJSON("data/raw/mlb_standings_2026.json",
                        simplifyVector = FALSE)
mlb_api_teams <- unlist(lapply(mlb_api_raw$records,
                             function(division) division$teamRecords),
                       recursive = FALSE)
mlb_verification <- lapply(seq_len(nrow(mlb_raw)), function(team_index) {
  csv_team <- mlb_raw[team_index, ]
  # API nicknames omit cities; Arizona uses a different nickname spelling.
  nickname <- if (csv_team$team == "Arizona Diamondbacks") {
    "D-backs"
  } else {
    csv_team$team
  }
  matches <- vapply(mlb_api_teams, function(record) {
    api_name <- record$team$name
    nickname == api_name || endsWith(nickname, paste0(" ", api_name))
  }, logical(1))
  stopifnot(sum(matches) == 1)
  record <- mlb_api_teams[[which(matches)]]
  splits <- record$records$splitRecords
  get_record <- function(venue) {
    split <- splits[[which(vapply(splits, function(x) x$type == venue,
                                 logical(1)))]]
    paste(split$wins, split$losses, sep = "-")
  }
  data.frame(
    team = csv_team$team, api_team = record$team$name,
    season = as.integer(record$season),
    overall_match = csv_team$w == record$wins && csv_team$l == record$losses,
    home_match = csv_team$home == get_record("home"),
    away_match = csv_team$away == get_record("away")
  )
})
mlb_verification <- bind_rows(mlb_verification)
stopifnot(nrow(mlb_verification) == 30,
          all(mlb_verification$season == 2026),
          all(mlb_verification$overall_match),
          all(mlb_verification$home_match), all(mlb_verification$away_match))
write_csv(mlb_verification, "data/clean/mlb_verification.csv")
