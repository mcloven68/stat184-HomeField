# Calculates intervals for all-game home win probabilities and tests direction
# Run combine_data.R first. MLB records are verified against the saved API snapshot.
analysis_results <- league_summary
analysis_results$ci_low <- NA_real_
analysis_results$ci_high <- NA_real_
analysis_results$decisive_games <- analysis_results$home_wins +
  analysis_results$away_wins
analysis_results$p_value <- NA_real_

# Uses all games for intervals; tests use only games that have a winner
for (league_index in seq_len(nrow(analysis_results))) {
  league <- analysis_results[league_index, ]
  interval <- binom.test(league$home_wins, league$games)$conf.int
  test <- binom.test(league$home_wins, league$decisive_games,
                     p = 0.5, alternative = "greater")
  analysis_results$ci_low[league_index] <- 100 * interval[1]
  analysis_results$ci_high[league_index] <- 100 * interval[2]
  analysis_results$p_value[league_index] <- test$p.value
}
# Adjusts the four tests together instead of selecting significant leagues
analysis_results$p_holm <- p.adjust(analysis_results$p_value, method = "holm")
write_csv(analysis_results, "data/clean/analysis_results.csv")
