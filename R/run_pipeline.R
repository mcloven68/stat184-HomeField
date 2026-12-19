# Runs saved-data processing and preserves the full inspection output
# Capture diagnostic output to keep the short report readable.
# Full checks remain accessible in diagnostic_output and the source scripts.
diagnostic_output <- capture.output({
  source("R/clean_premier_league.R")
  source("R/clean_nfl.R")
  source("R/clean_nba.R")
  source("R/clean_mlb.R")
  source("R/verify_mlb.R")
  source("R/combine_data.R")
  source("R/analysis.R")
  source("R/graphics.R")
  source("R/export_diagnostics.R")
})

