# Builds report figures and saves full-size copies for separate inspection
# Run analysis.R first. MLB labels explicitly indicate unverified provenance.
dir.create("figures", showWarnings = FALSE)
league_order <- c("NFL", "NBA", "Premier League", "MLB (provisional)")
theme_home <- function() {
  theme_minimal(base_size = 10) +
    theme(text = element_text(color = "#262626"),
          panel.grid.minor = element_blank(),
          panel.grid.major = element_line(color = "#E3E6E8"),
          plot.background = element_rect(fill = "white", color = NA),
          plot.title = element_text(color = "#17324D", size = 12),
          strip.text = element_text(color = "#17324D", face = "bold"),
          plot.margin = margin(8, 12, 8, 8))
}
plot_teams <- team_summary |>
  mutate(league = factor(if_else(sport == "MLB",
    "MLB (provisional)", sport), levels = league_order))
plot_leagues <- analysis_results |>
  mutate(league = factor(if_else(sport == "MLB",
    "MLB (provisional)", sport), levels = league_order))

# Team names remain readable in a separate full-size figure
team_plot <- ggplot(plot_teams,
                    aes(home_win_pct, reorder(team, home_win_pct))) +
  geom_col(fill = "#287A9F") +
  facet_wrap(~ league, scales = "free_y", ncol = 2) +
  scale_x_continuous(limits = c(0, 100),
                     labels = function(x) paste0(x, "%")) +
  labs(x = "Home wins (% of completed home games)", y = NULL) +
  theme_home()

# Shows the spread across teams, with points exposing the small distributions
distribution_plot <- ggplot(plot_teams, aes(league, home_win_pct)) +
  geom_boxplot(outlier.shape = NA, fill = "#C5DFEA") +
  geom_point(position = position_jitter(width = 0.08, seed = 184),
             alpha = 0.5, size = 1) +
  scale_y_continuous(limits = c(0, 100),
                     labels = function(x) paste0(x, "%")) +
  labs(x = NULL, y = "Team home win rate") +
  theme_home()

# Uses a data-derived title without presenting provisional MLB as established
confirmed <- plot_leagues |> filter(sport != "MLB")
leader <- confirmed$sport[which.max(confirmed$home_win_pct)]
league_plot <- ggplot(plot_leagues, aes(home_win_pct, league)) +
  scale_y_discrete(limits = rev(league_order)) +
  geom_errorbar(aes(xmin = ci_low, xmax = ci_high), width = 0.15) +
  geom_point(aes(color = sport == leader), size = 3, show.legend = FALSE) +
  geom_text(aes(label = sprintf("%.1f%%", home_win_pct)),
            nudge_y = 0.24, size = 3) +
  scale_color_manual(values = c("#777777", "#287A9F")) +
  scale_x_continuous(limits = c(0, 100),
                     labels = function(x) paste0(x, "%")) +
  labs(title = paste(leader, "has the highest home win rate"),
       subtitle = "Among NBA, NFL and Premier League; MLB provisional",
       x = "Home wins (% of completed games)", y = NULL) +
  theme_home() +
  theme(plot.title = element_text(size = 11),
        plot.subtitle = element_text(size = 8),
        plot.margin = margin(8, 16, 8, 8))
ggsave("figures/team_home_win_percentages.png", team_plot,
       width = 10, height = 13, dpi = 300)
ggsave("figures/team_distributions.png", distribution_plot,
       width = 7, height = 3, dpi = 300)
ggsave("figures/league_comparison.png", league_plot,
       width = 9, height = 3.5, dpi = 300)

# Selects one lowest and highest team per league; alphabetical tie-breaking
# The complete comparison is still exported above, so no teams are lost.
selected_teams <- plot_teams |>
  group_by(league) |>
  arrange(home_win_pct, team, .by_group = TRUE) |>
  slice(c(1, n())) |>
  ungroup() |>
  mutate(team_label = paste(team, sprintf("(%.1f%%)", home_win_pct)))
team_compact_plot <- ggplot(selected_teams,
                           aes(home_win_pct, reorder(team_label, home_win_pct))) +
  geom_segment(aes(x = 0, xend = home_win_pct,
                   yend = reorder(team_label, home_win_pct)), color = "#CBD8DF") +
  geom_point(color = "#287A9F", size = 2.5) +
  facet_wrap(~ league, scales = "free_y", ncol = 2) +
  scale_x_continuous(limits = c(0, 100), breaks = c(0, 50, 100),
                     labels = function(x) paste0(x, "%")) +
  labs(x = "Home win percentage", y = NULL) + theme_home() +
  theme(axis.text.y = element_text(size = 8))
ggsave("figures/team_comparison_selected.png", team_compact_plot,
       width = 8, height = 3, dpi = 300)
