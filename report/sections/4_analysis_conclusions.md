4.1 Statistical test used to test the hypotheses and output
Both variables were first checked with the Shapiro–Wilk normality test. Neither was normally distributed (trading volume: W = 0.975, p = 0.00023; price range: W = 0.912, p < 0.001), which matches the right skew seen in Figures 2 and 3. Pearson's correlation assumes normal data, so Spearman's rank correlation was used instead. Because it works on ranks, it measures a monotonic relationship without assuming normality and is less affected by extreme trading days.

R output (from Rscript.log):

	Shapiro-Wilk normality test

data:  tesla$Volume_M
W = 0.97524, p-value = 0.00023

	Shapiro-Wilk normality test

data:  tesla$Pct_Range
W = 0.91195, p-value = 5.383e-11

	Spearman's rank correlation rho

data:  tesla$Volume_M and tesla$Pct_Range
S = 1619008, p-value = 2.508e-10
alternative hypothesis: true rho is not equal to 0
sample estimates:
      rho 
0.3856923 

4.2 The null hypothesis is rejected based on the p-value
The Spearman test gave ρ = 0.386 with p = 2.508 × 10⁻¹⁰. This p-value is far smaller than the significance level of 0.05, so H0 is rejected and H1 is accepted: Tesla's daily trading volume and daily percentage price range are significantly correlated. The positive sign shows that busier trading days tended to have wider price ranges, while the size of ρ points to a moderate rather than strong association. As a robustness check, Pearson's correlation gave r = 0.482 (p < 0.001), so the conclusion does not depend on the choice of test.

6.1 Results explained
This study analysed 251 trading days of Tesla stock data from August 2022 to August 2023. Shapiro–Wilk tests showed that neither trading volume nor percentage price range was normally distributed, so Spearman's rank correlation was used. It found a moderate, positive and statistically significant correlation (ρ = 0.386, p < 0.001), and a Pearson check agreed (r = 0.482). H0 was rejected: days with more shares traded generally had larger intraday price ranges.

6.2 Interpretation of the results
For Tesla, heavy trading and large price swings tend to happen on the same days. This fits the view that both respond to new information reaching the market (Clark, 1973; Karpoff, 1987). Traders could treat unusually high volume as a sign of higher risk. However, ρ = 0.386 is only moderate, and correlation does not prove causation: earnings releases, news about the CEO or market-wide shocks could drive both variables at once.

6.3 Reasons and/or implications for future work, limitations
The study covers one stock over one year, so the findings may not apply elsewhere, and news or market-wide effects were not controlled for. Future work could use several years of data, compare other electric-vehicle stocks, or add a market index to test whether the relationship holds more widely.