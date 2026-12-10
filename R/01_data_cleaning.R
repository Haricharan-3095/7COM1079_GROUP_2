# 01_data_cleaning.R
# 7COM1079 - Tesla (TSLA) daily stock data, 29 Aug 2022 - 28 Aug 2023
# Purpose: load the raw CSV, fix structural errors, remove redundant columns,
#          create the variables needed for the research question, save clean data.

library(tidyverse)

# ---- 1. Load raw data ----
# ERROR FOUND: header has 9 names but each row has 10 values (unnamed index
# column). Fix: skip the faulty header and supply correct names.
raw <- read_csv(
  "data/tesla_data.csv",
  skip = 1,
  col_names = c("Row", "Date", "Open", "High", "Low", "Close",
                "Adj_Close", "Volume", "Cumulative_Open", "Price_Change"),
  show_col_types = FALSE
)

# ---- 2. Data quality checks ----
cat("Rows x columns:", dim(raw), "\n")
cat("Missing values per column:\n"); print(colSums(is.na(raw)))
cat("Duplicate rows:", sum(duplicated(raw)), "\n")
cat("Duplicate dates:", sum(duplicated(raw$Date)), "\n")
cat("Any High < Low:", any(raw$High < raw$Low), "\n")
cat("Adj_Close identical to Close:", all(raw$Adj_Close == raw$Close), "\n")
cat("Cumulative_Open is a running total of Open:",
    isTRUE(all.equal(raw$Cumulative_Open, cumsum(raw$Open))), "\n")
cat("Price_Change is Open minus previous Open:",
    isTRUE(all.equal(raw$Price_Change[-1], diff(raw$Open))), "\n")

# ---- 3. Clean ----
tesla <- raw %>%
  select(Date, Open, High, Low, Close, Volume) %>%
  mutate(
    Date      = as.Date(Date),
    Volume_M  = Volume / 1e6,                # trading volume, millions of shares
    Pct_Range = (High - Low) / Open * 100    # daily price range, % of opening price
  ) %>%
  distinct() %>%
  drop_na() %>%
  arrange(Date)

# ---- 4. Summary ----
print(summary(select(tesla, Volume_M, Pct_Range)))

# ---- 5. Save ----
write_csv(tesla, "data/tesla_clean.csv")
cat("Clean data saved:", nrow(tesla), "rows\n")