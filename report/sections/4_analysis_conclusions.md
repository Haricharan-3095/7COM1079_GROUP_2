# Analysis and conclusions: sections 4.1, 4.2, 6.1-6.3 (Sri Lakshmi Mandadapu)

## 4.1 Statistical test used to test the hypotheses and output (75 words)

Both variables were first checked with the Shapiro–Wilk normality test. Neither was normally distributed (trading volume: W = 0.975, p = 0.00023; price range: W = 0.912, p < 0.001), which matches the right skew seen in Figure 2. Pearson's correlation assumes normal data, so Spearman's rank correlation was used instead. Because it works on ranks, it measures a monotonic relationship without assuming normality and is less affected by extreme trading days.

## 4.2 The null hypothesis is rejected based on the p-value (100 words)

The Spearman test gave ρ = 0.386 with p = 2.508 × 10⁻¹⁰. This p-value is far smaller than the significance level of 0.05, so H0 is rejected and H1 is accepted: Tesla's daily trading volume and daily percentage price range are significantly correlated. The positive sign shows that busier trading days tended to have wider price ranges, while the size of ρ points to a moderate rather than strong association. As a robustness check, Pearson's correlation gave r = 0.482 (p < 0.001), so the conclusion does not depend on the choice of test.

## 6.1 Results explained (75 words)

This study analysed 251 trading days of Tesla stock data from August 2022 to August 2023. Shapiro–Wilk tests showed that neither trading volume nor percentage price range was normally distributed, so Spearman's rank correlation was used. It found a moderate, positive and statistically significant correlation (ρ = 0.386, p < 0.001), and a Pearson check agreed (r = 0.482). H0 was rejected: days with more shares traded generally had larger intraday price ranges.

## 6.2 Interpretation of the results (75 words)

For Tesla, heavy trading and large price swings tend to happen on the same days. This fits the view that both respond to new information reaching the market (Karpoff, 1987; Lamoureux and Lastrapes, 1990). Traders could treat unusually high volume as a sign of higher risk. However, ρ = 0.386 is only moderate, and correlation does not prove causation: earnings releases, news about the CEO or market-wide shocks could drive both variables at once.

## 6.3 Reasons and/or implications for future work, limitations of your study (50 words)

The study covers one stock over one year, so the findings may not apply elsewhere, and news or market-wide effects were not controlled for. Future work could use several years of data, compare other electric-vehicle stocks, or add a market index to test whether the relationship holds more widely.