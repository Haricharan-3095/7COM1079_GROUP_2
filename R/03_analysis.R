# 03_analysis.R
# RQ: Is there a correlation between Tesla's daily percentage price range
#     (dependent variable) and its daily trading volume (independent variable)?
# H0: no correlation (rho = 0); H1: a correlation exists (rho != 0)

library(tidyverse)

tesla <- read_csv("data/tesla_clean.csv", show_col_types = FALSE)

# ---- 1. Descriptive statistics ----
print(summary(select(tesla, Volume_M, Pct_Range)))

# ---- 2. Normality check (Shapiro-Wilk) ----
# p < 0.05 means the variable is not normally distributed
print(shapiro.test(tesla$Volume_M))
print(shapiro.test(tesla$Pct_Range))

# ---- 3. Correlation test ----
# Both variables are non-normal, so Spearman's rank correlation is used
result <- cor.test(tesla$Pct_Range, tesla$Volume_M,
                   method = "spearman", exact = FALSE)
print(result)

# ---- 4. Decision ----
if (result$p.value < 0.05) {
  cat("p < 0.05: reject H0 - there is a significant correlation\n")
} else {
  cat("p >= 0.05: do not reject H0 - no significant correlation\n")
}

# ---- 5. Robustness check: Pearson correlation (for comparison only) ----
# Pearson assumes normality, which was not met, so it is NOT the main test.
# It is reported only to show the conclusion does not depend on the test choice.
pearson <- cor.test(tesla$Pct_Range, tesla$Volume_M, method = "pearson")
print(pearson)
