# 5. Evaluation – group's experience at 7COM1079

Author: Praneethreddy Vudem (25033257), Member 5

## 5.1. What went well

Choosing a specific, testable research question early gave the project a clear direction. While cleaning the data, the group spotted a misaligned header that would have shifted every column, and corrected it before any analysis. Dividing the report by section gave each member a defined part to own. GitHub kept the scripts, plots and drafts together, and because the R scripts run end to end, every figure and statistic can be reproduced.

## 5.2. Points for improvement

Several members had little experience with Git and R, so installing and configuring the tools took longer than planned; a short joint setup session at the start would have saved time. The literature search also started late and should have run in parallel with the analysis. Separate section files avoided conflicts, but agreeing a shared writing style from the beginning would have reduced editing during final assembly.

## 5.3. Group's time management

Much of the work was completed in the last few days before the 14 December deadline. A shared timeline and daily check-ins kept everyone on track, and internal deadlines set one day early left time for proofreading. Starting sooner would have reduced the pressure.

## 5.4. Project's overall judgement

The project met its aim. The group cleaned the dataset, produced suitable plots and selected an appropriate statistical test, which gave a clear answer to the research question. All results can be reproduced from the R scripts on GitHub, and each member contributed through their own commits.

## 5.6. Comment on the GitHub log output

Appendix B contains the full GitHub log. It records commits from all five members, each with a message describing the change. The three most significant commits are:

1. Commit Message: "Fix shifted header,remove redundant columns, add Pct_Range variable". This corrected the misaligned columns so the data could be used, and created the price range variable the research question depends on.
2. Commit Message: "Add scatter plot and histograms for volume vs price range". This produced the main visual evidence for the research question and the histograms that justified a non-parametric test.
3. Commit Message: "Add Shapiro-Wilk normality tests and Spearman correlation test". This ran the test that evaluated the hypotheses and answered the research question.
