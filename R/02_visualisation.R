# 02_visualisation.R
# Plots for RQ: correlation between daily % price range (dependent variable)
# and daily trading volume (independent variable)

library(tidyverse)

tesla <- read_csv("data/tesla_clean.csv", show_col_types = FALSE)

# ---- Figure 1: scatter plot with linear trend line ----
# Dependent variable (price range) on the y-axis, independent (volume) on the x-axis
p_scatter <- ggplot(tesla, aes(x = Volume_M, y = Pct_Range)) +
  geom_point(aes(colour = "Trading day"), alpha = 0.7) +
  geom_smooth(aes(colour = "Linear trend line"), method = "lm",
              formula = y ~ x, se = TRUE) +
  scale_colour_manual(name = "Legend",
                      values = c("Trading day" = "steelblue",
                                 "Linear trend line" = "red")) +
  labs(title = "Tesla Daily Price Range vs Daily Trading Volume (Aug 2022 - Aug 2023)",
       x = "Daily trading volume (millions of shares)",
       y = "Daily price range (% of opening price)") +
  theme_minimal() +
  theme(legend.position = "bottom")
ggsave("output/scatter_range_volume.png", p_scatter, width = 8, height = 5, dpi = 300, bg = "white")

# ---- Figure 2: histogram of the dependent variable with normal curve overlay ----
bin_width <- 0.5
p_hist <- ggplot(tesla, aes(x = Pct_Range)) +
  geom_histogram(aes(fill = "Observed trading days"), binwidth = bin_width,
                 colour = "white") +
  stat_function(aes(colour = "Normal curve"),
                fun = function(x) dnorm(x, mean = mean(tesla$Pct_Range),
                                        sd = sd(tesla$Pct_Range)) *
                  nrow(tesla) * bin_width,
                linewidth = 1) +
  scale_fill_manual(name = NULL, values = c("Observed trading days" = "darkorange")) +
  scale_colour_manual(name = NULL, values = c("Normal curve" = "blue")) +
  labs(title = "Distribution of Tesla Daily Price Range with Normal Curve",
       x = "Daily price range (% of opening price)",
       y = "Number of trading days") +
  theme_minimal() +
  theme(legend.position = "bottom")
ggsave("output/histogram_range_normal.png", p_hist, width = 8, height = 5, dpi = 300, bg = "white")