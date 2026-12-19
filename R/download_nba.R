# Reproduces the acquisition method described in Blake's AI log.
# This is a reconstruction, not a recovered original download script.
# Run separately from the report; it must never collect live data at render.
# Install hoopR beforehand. Existing raw snapshots are protected.
box_path <- "data/raw/nba_team_box_2026.csv"
schedule_path <- "data/raw/nba_schedule_2026.csv"
if (file.exists(box_path) || file.exists(schedule_path)) {
  stop("Raw NBA snapshots already exist. Preserve them before any new download.")
}
dir.create("data/raw", recursive = TRUE, showWarnings = FALSE)
nba_box_download <- hoopR::load_nba_team_box(seasons = 2026)
nba_schedule_download <- hoopR::load_nba_schedule(seasons = 2026)
readr::write_csv(nba_box_download, box_path)
readr::write_csv(nba_schedule_download[vapply(nba_schedule_download,
                                           is.atomic, logical(1))],
                 schedule_path)
