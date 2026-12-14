1.2. The data set (75 words)

The dataset contains daily Tesla (TSLA) stock data for 251 trading days, from 29 August 2022 to 28 August 2023. Variables are Date, Open, High, Low, Close, Adjusted Close, Volume, Cumulative Open and Price Change. During cleaning, a misaligned header caused by an unnamed index column was corrected, and redundant columns were removed. No duplicates or further missing values were found. Two variables were derived: Volume (millions of shares) and daily percentage price range.
1.3. Research question (50 words)

Is there a correlation between Tesla's daily percentage price range and its daily trading volume between August 2022 and August 2023?
The dependent variable is daily percentage price range, calculated as (High - Low) / Open x 100. The independent variable is daily trading volume, in millions of shares.
1.4.  Null hypothesis and alternative hypothesis (H0/H1) (100 words)

H0 (null hypothesis): There is no correlation between Tesla’s daily percentage price range and its daily trading volume (ρ = 0).
H1 (alternative hypothesis): There is a correlation between Tesla’s daily percentage price range and its daily trading volume (ρ ≠ 0).

ρ is Spearman’s rank correlation coefficient. The dependent variable is daily percentage price range and the independent variable is daily trading volume. The test is two-tailed, as no direction was assumed. A significance level of α = 0.05 is used: if p < 0.05, H0 is rejected; if p ≥ 0.05, we fail to reject H0.
