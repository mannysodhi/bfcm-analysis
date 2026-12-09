# Stage 1 link sheet (built Dec 7, 2026)

One source per year. Fill newest year first. Copy numbers exactly as published.
Paste the link you used into `source_url`. Put the release date in `published_date` (YYYY-MM-DD).

## 1. Adobe: bfcm_adobe.csv (3 rows per year: Thanksgiving, Black Friday, Cyber Monday)

| Year | Release (Adobe) | Notes |
|---|---|---|
| 2026 | https://news.adobe.com/news/2026/12/us-cyber-monday-hits-record | All 3 days in one release |
| 2025 | https://news.adobe.com/news/2025/12/adobe-cyber-monday-hits-record | Thanksgiving is in the Jan season recap: https://news.adobe.com/news/downloads/pdfs/2026/01/010726-holiday-shopping-season-2025.pdf |
| 2024 | https://news.adobe.com/news/2024/12/120324-adi-cyber-monday-recap | |
| 2023 | https://news.adobe.com/news/news-details/2023/media-alert-adobe-cyber-monday-surges-to-12-4-billion-in-online-spending-breaking-e-commerce-record | All 3 days in one release |
| 2022 | https://news.adobe.com/news/news-details/2022/adobe-cyber-monday-drove-11-3-billion-in-online-spending-breaking-e-commerce-record | |
| 2021 | https://blog.adobe.com/en/publish/2021/11/30/adobe-consumers-spent-10-8-billion-on-cyber-monday-109-8-billion-so-far-this-holiday-season | Cyber Monday went DOWN this year |
| 2020 | https://business.adobe.com/blog/the-latest/cyber-week-online-shopping | |
| 2019 | https://blog.adobe.com/en/publish/2019/12/02/adobe-data-shows-record-cyber-monday-with-9-2-billion-in-online-sales | WATCH: CM is $9.2B here, but Adobe's 2020 release calls it $9.4B. Decide which and note it |
| 2018 | https://blog.adobe.com/en/publish/2018/11/24/adi-thanksgiving-to-cyber-monday-update | Backup for BF/TG: https://www.cnbc.com/2018/11/27/cyber-monday-sales-break-record-a-record-7point9-billion-spent-online.html |
| 2017 | https://www.businesswire.com/news/home/20171127006096/en/ | Adobe's own release, hosted on BusinessWire |
| 2016 | https://blog.adobe.com/en/publish/2016/11/30/cyber-monday-2016-smashes-online-shopping-records | BF total: https://blog.adobe.com/en/publish/2016/11/27/2016-holiday-shopping-up-to-the-minute-data-from-adi |

COACH CHECK when you get to 2016 -> 2017: compare the dollar jump to the yoy_pct Adobe reports. Do they match? If not, what does that tell you, and what do you do with 2016?

## 2. Salesforce: bfcm_salesforce.csv (BF + CM, region = US or global)

| Year | Release (Salesforce) | Notes |
|---|---|---|
| 2026 | https://www.salesforce.com/news/?p=97369 | If BF/CM not shown: https://chainstoreage.com/salesforce-cyber-monday-drives-145-billion-us-online-sales |
| 2025 | https://investor.salesforce.com/news/news-details/2025/Salesforce-Data-AI-and-Agents-Propel-Cyber-Week-to-Record-336-6B-in-Global-Spend/default.aspx | |
| 2024 | https://salesforce.com/news/press-releases/2024/12/04/cyber-week-ai-sales/ | |
| 2023 | https://investor.salesforce.com/news/news-details/2023/Salesforce-Data-Reveals-Record-Breaking-Cyber-Week-298B-in-Global-Digital-Sales-51B-in-AI-Influenced-Purchases/default.aspx | |
| 2022 | https://www.salesforce.com/news/press-releases/2022/11/29/cyber-week-2022/ | BF/CM dollars are GLOBAL only; U.S. = growth % only |
| 2021 | https://www.salesforce.com/news/press-releases/2021/12/01/cyber-monday-black-friday-statistics-2021/ | Growth % only, no day dollars -> leave dollars blank |
| 2018-2020 | not found yet | Ask me if you want them; blanks are fine |

Heads-up: Salesforce's "Cyber Week" is 7 days (Tue-Mon); Adobe's is 5 (Thu-Mon). Never compare their weekly totals.

## 3. Discounts: bfcm_discounts.csv (category, best day, peak % off)

- Use the same Adobe link for each year; look for "best day to buy" or "discounts peaked" lines.
- If the best day comes from Adobe's pre-season forecast (Sept/Oct release), set is_forecast = 1.
- Start at 2026 and go back as far as the releases give category lines (about 2019).

## Data notes: bfcm_adobe.csv (filled Dec 7, 2026; 2024-2026 by Manny, 2016-2023 by Claude in grunt mode)

How it was done: each year's release was read directly and numbers were copied exactly as published. Then every reported YoY % was checked against the YoY implied by the previous year's dollars. Every year from 2018 to 2026 matches within about 1 point.

- 2016 -> 2017 SERIES BREAK: Adobe reported BF 2017 +17% and CM 2017 +16.8%, but the dollars jump +51% and +91% from the 2016 rows. Adobe changed its retailer panel or method between those years, so the 2016 dollars are NOT comparable to 2017+. Keep the 2016 rows for reference but start dollar trends at 2017. 2016 YoY % values are internally consistent.
- 2019 Cyber Monday: Adobe's Dec 2, 2019 blog gave a $9.2B projection as of 7 PM. The final $9.4B comes from Adobe's 2020 recap ("beating last year's $9.4 billion record"), so that row's source is the 2020 page. YoY was left blank (not stated).
- 2017 rows use three sources: Adobe blog (TG), CNBC citing Adobe's final update (BF + 17% YoY), and Adobe's BusinessWire release (CM + 16.8%). The BusinessWire link may now redirect to an index page.
- 2018 page is dated 11-24-2018 but was updated after Cyber Monday; that date is kept as shown.
- Blank YoY: 2017 TG, 2018 TG, 2021 TG ("stayed flat", no %), 2019 CM.
- mobile_share is mixed: some years say "mobile devices", others "smartphones" only (2020, 2021, 2023). Treat it as context only, not a clean trend.
- BNPL is only reported for Cyber Monday in some years (2023-2026).

## Data notes: bfcm_salesforce.csv (Claude, grunt mode, Dec 7)

- Read each Salesforce release; YoY cross-check passes for 2024-2026 (within ~0.5 pt).
- 2026: Salesforce's final Dec 3 recap gives only Cyber Week totals, no day figures. BF and CM day numbers come from Salesforce statements reported by AP (NBC Bay Area) and Chain Store Age.
- 2023 CM: growth % only, no dollars. 2022: global dollars only, no YoY (the % in that release are Commerce Cloud only, excluded). 2021: BF growth % only; no CM figures.
- 2018-2020 not collected.
- Salesforce rounds to whole % and often to whole billions; Adobe gives one decimal.

## Data notes: bfcm_discounts.csv (Claude, grunt mode, Dec 7)

- Rows per year: 2026 forecast (8), 2025 actual (6), 2025 forecast (8), 2024 forecast (7), 2019 actual (5). Category names are lowercase with underscores; days add saturday/sunday where Adobe named them.
- 2025 actual comes from Adobe's Jan 2026 season recap: it names the deepest-discount DAY per category, but its % chart can't be tied to categories, so peak_discount_pct is blank there. Computers and furniture are not stated.
- 2025 forecast names no best day for furniture (blank).
- 2024 forecast: sporting goods not listed on Adobe's page (skipped). A later AP/TNND update (late Nov 2024) moved some calls (e.g., toys to Black Friday at 29%); the Sept release was used.
- 2019 actual is from the Dec 2, 2019 blog: "sunday" = Dec 1, 2019.
- CAUTION: Adobe's 2026 forecast lists "last year" peaks identical to the 2024 peaks in its 2025 forecast (e.g., electronics 30.1%), so those "vs. last year" numbers were NOT used.
- BIG GAP: no actual best-day-by-category for 2020-2024 or 2026 yet (2026 season recap comes out in January 2027). Sub-question 1 currently rests on 2 actual years plus 3 forecasts.

## Search for 2022-2023 ACTUAL best day by category (Dec 8, ~12:15 AM)

Result: Adobe does not publish it for 2022 or 2023. Checked: both Cyber Monday recaps, both January "Unboxing the holiday results" PDFs, both season recaps.
- 2023 actual: only season-wide peaks by category (electronics 31%, toys 28%, apparel 24%...) and Cyber-Monday-day peaks. No "best day" per category.
- 2022 actual: the only day-level statement is "Savings for Appliances and Sporting Goods peaked the week after Cyber Week"; other categories "saved the most during the days between Thanksgiving and Cyber Monday" (too vague to use). 2 rows added as week_after_cyber_week.
- Added FORECAST rows for 2022 (Axios citing Adobe's Nov 23, 2022 update; computers/furniture from Adobe's Oct 2022 forecast via Supermarket News) and 2023 (Adobe Oct 5, 2023 forecast).
- 2023 forecast says sporting goods best on "Wednesday (Dec. 4)", but Dec 4, 2023 was a Monday. Recorded as 2023-12-04; treat as uncertain.
- So the discount table is now: forecasts 2022-2026 (every year) + actual best days for 2019, 2022 (2 categories), 2025.

## bfcm_cm_discounts.csv (Claude, Dec 8 ~12:15 AM; idea from Gemini's search, every number re-checked on Adobe's own pages)

What it is: how deep discounts went ON Cyber Monday for each category (peak % off listed price). Not "best day".
- explicit_cm = 1: the sentence itself ties the % to Cyber Monday. 0: the % sits in the Cyber Monday section but the sentence doesn't say "Cyber Monday".
- 2024 release lists only 5 categories.
- 2021 not included: those numbers only appear as "(vs. X in 2021)" comparisons in the 2022 release.
- Gemini rows NOT used as-is: it set best_day = cyber_monday for every row (circular), marked a 2021 forecast as actual, and used Drugstore News for numbers Adobe publishes itself.
- Resolves the 2023 sporting goods flag: Adobe's Nov 28, 2023 release says Monday (Dec. 4) is the best day for sporting goods (21%), so Dec. 4 is correct and "Wednesday" in the Oct forecast was a typo.
