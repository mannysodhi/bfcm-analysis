# Black Friday vs Cyber Monday: Which Day Should I Shop?

**Short answer: it depends on what's in your cart.** TVs on Black Friday, electronics on Cyber Monday, and start checking prices on Thanksgiving.

**[Interactive dashboard on Tableau Public](https://public.tableau.com/app/profile/manmeet.sodhi/viz/BlackFridayvsCyberMonday/Dashboard1)**

![Dashboard](figures/dashboard.png)

**[50-second walkthrough video](figures/bfcm_walkthrough_final.mp4)**

## Question
As a shopper, which day should I focus on in 2027, Black Friday or Cyber Monday, and for which kinds of items?

### Sub-questions
1. Where does Adobe say to buy each category, and how often did its call hold up?
2. Is Cyber Monday's online lead over Black Friday growing or shrinking?
3. Are the best deals moving earlier (to Thanksgiving / Black Friday)?

### Hypothesis
Black Friday's online sales are growing faster, so Cyber Monday's online lead is shrinking.
Wrong if Cyber Monday's share of combined BF+CM online spend stays flat or rises.

## Data
| Source | What | Years |
|---|---|---|
| [Adobe Analytics recaps](https://news.adobe.com/news/2026/12/us-cyber-monday-hits-record) | U.S. online spend on Thanksgiving, Black Friday, Cyber Monday | 2016-2026 (trends from 2017) |
| [Adobe holiday forecasts](https://business.adobe.com/assets/resources/holiday-shopping-report/2026/pdf/2026-adobe-digital-insights-holiday-forecast.pdf) | Forecast best day and peak discount by category | 2022-2026 forecasts; actuals for 2019, 2022 (partial), 2025 |
| [Salesforce Shopping Index](https://investor.salesforce.com/news/news-details/2025/Salesforce-Data-AI-and-Agents-Propel-Cyber-Week-to-Record-336-6B-in-Global-Spend/default.aspx) | Black Friday and Cyber Monday online sales (different method from Adobe) | 2021-2026 |

Every row in `data/*.csv` has a `source_url`. Notes on each source are in `data/LINKS.md`.

## Method
1. **SQL (SQLite):** `sql/00_load.sql` loads the 4 CSVs into `data/bfcm.db`; `sql/01_queries.sql` has 8 queries (pivots, LAG for year-over-year growth, CTEs, a self-join). Run: `sqlite3 -box data/bfcm.db < sql/01_queries.sql`
2. **Python (pandas, matplotlib):** `notebooks/01_analysis.ipynb` builds the charts in `figures/` and the 2027 picks table, and exports Tableau-ready CSVs to `data/tableau/`.
3. **Tableau Public:** 4 sheets on one dashboard (picks table, best-day heatmap, Cyber Monday share line, Adobe vs Salesforce bars).

## Repo structure
```
data/        raw CSVs (source_url on every row), bfcm.db, tableau/ exports, LINKS.md
sql/         00_load.sql, 01_queries.sql
notebooks/   01_analysis.ipynb
figures/     chart images + dashboard.png
```

## Charts
Built in Python (pandas, matplotlib) in `notebooks/01_analysis.ipynb`, styled to match the dashboard.

![Online spend by day](figures/01_spend_by_year.png)
![Cyber Monday share](figures/02_cm_share.png)
![Adobe vs Salesforce](figures/03_adobe_vs_salesforce.png)
![Best day by category](figures/04_best_day_grid.png)

## Findings
1. Cyber Monday's share of Black Friday + Cyber Monday online spend fell from 56.7% to 54.4% (2017-2026), with three straight years of decline since 2023. (sql/01_queries.sql, Q3)
2. Black Friday out-grew Cyber Monday in 6 of the last 9 years (2018-2026), including the last 3 in a row; Cyber Monday held up better in 2021 and grew faster in 2022-2023. (Q5)
3. The two biggest data sources disagree on the winner: in 2026, Adobe counted $15.6B on Cyber Monday vs $13.1B on Black Friday, while Salesforce counted $19.1B on Black Friday vs $14.5B on Cyber Monday. (Q6)
4. Adobe's category calls: consistent only for TVs (Black Friday, 5 of 5 forecasts) and electronics (Cyber Monday, 4 of 5); where actual results exist, its call matched 5 of 7 times, missing sporting goods both times. (Q7, Q8)

## Recommendations
1. **TVs → Black Friday.** Adobe named Black Friday the best day for TV deals in 5 of 5 yearly forecasts (2022-2026).
2. **Electronics → Cyber Monday.** Adobe named Cyber Monday the best day for electronics in 4 of 5 forecasts.
3. **Start checking on Thanksgiving.** Thanksgiving Day was Adobe's forecast best day at least once for 5 of 8 categories (2022-2026), so the best deals can start a day before Black Friday. Check prices Thanksgiving Day, not Friday morning.

## Limitations
- **U.S. online sales only.** No in-store data, so nothing here says whether stores beat online prices.
- **Best day by category is mostly Adobe's forecast.** Actual results were published only for 2019, 2022 (partial) and 2025.
- **Discounts are peak % off list price** (the best doorbusters), not average savings, and they say nothing about prices raised before the sale.
- **Adobe and Salesforce measure differently** (different retailers; Salesforce extrapolates). Compare which day wins within each source; never add, average or compare their dollar totals.
- **Adobe changed its panel between 2016 and 2017**, so dollar trends start at 2017.
- **Dollars are not adjusted for inflation.**
- **Only final post-Cyber-Monday recaps are used**, not forecasts or weekend flash numbers.
- **Recalculated year-over-year growth can differ from Adobe's reported figure by up to ~1 point** because published dollar figures are rounded.
- **The Cyber Monday share chart uses a 50-60% axis** so a 2.3-point change is visible; the change is real but small.

## Author
Manmeet (Manny) Sodhi · [GitHub](https://github.com/mannysodhi) · [Tableau Public](https://public.tableau.com/app/profile/manmeet.sodhi)
