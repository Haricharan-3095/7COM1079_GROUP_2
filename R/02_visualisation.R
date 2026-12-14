# 02_visualisation.R
# Plots for RQ: correlation between daily trading volume and daily % price range

library(tidyverse)

tesla <- read_csv("data/tesla_clean.csv", show_col_types = FALSE)

# ---- Main plot: scatter plot with linear trend line ----
p_scatter <- ggplot(tesla, aes(x = Volume_M, y = Pct_Range)) +
  geom_point(colour = "steelblue", alpha = 0.7) +
  geom_smooth(method = "lm", se = TRUE, colour = "red") +
  labs(title = "Tesla Daily Trading Volume vs Daily Price Range (Aug 2022 - Aug 2023)",
       x = "Daily trading volume (millions of shares)",
       y = "Daily price range (% of opening price)") +
  theme_minimal()
ggsave("output/scatter_volume_range.png", p_scatter, width = 8, height = 5, dpi = 300)

# ---- Histogram: trading volume ----
p_hist_vol <- ggplot(tesla, aes(x = Volume_M)) +
  geom_histogram(binwidth = 15, fill = "steelblue", colour = "white") +
  labs(title = "Distribution of Tesla Daily Trading Volume",
       x = "Daily trading volume (millions of shares)",
       y = "Number of trading days") +
  theme_minimal()
ggsave("output/histogram_volume.png", p_hist_vol, width = 8, height = 5, dpi = 300)

# ---- Histogram: daily % price range ----
p_hist_range <- ggplot(tesla, aes(x = Pct_Range)) +
  geom_histogram(binwidth = 0.5, fill = "darkorange", colour = "white") +
  labs(title = "Distribution of Tesla Daily Price Range",
       x = "Daily price range (% of opening price)",
       y = "Number of trading days") +
  theme_minimal()
ggsave("output/histogram_pct_range.png", p_hist_range, width = 8, height = 5, dpi = 300)
# ---- Additional plot: daily price range over time ----
p_time <- ggplot(tesla, aes(x = Date, y = Pct_Range)) +
  geom_line(colour = "darkorange") +
  labs(title = "Tesla Daily Price Range Over Time (Aug 2022 - Aug 2023)",
       x = "Date", y = "Daily price range (% of opening price)") +
  theme_minimal()
ggsave("output/timeseries_pct_range.png", p_time, width = 8, height = 5, dpi = 300)
