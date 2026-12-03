# Data Analyst Portfolio: Mission Ready NZ

Projects completed during the **Mission Ready NZ Data Analyst course**. Each mission is a hands-on analysis of a realistic business dataset, building up from spreadsheet analysis to SQL and Power BI reporting.

**Tools used:** Excel (formulas, VLOOKUP, conditional formatting) · Power Query · SQL (MySQL) · Power BI · DAX

## Missions

| Mission | Focus | Tools | Folder |
|---|---|---|---|
| 1 | Supermarket sales: filtering, data cleaning, date normalisation, revenue and profit by product line, member vs normal customer patterns | Excel | [Mission-1](Mission-1) |
| 2 | Airline social media posts: Power Query transformations, engagement analysis, duplicates, conditional formatting, interaction scores | Excel, Power Query | [Mission-2](Mission-2) |
| 3 | Data science job listings: querying, filtering, aggregation, and data-correction statements | SQL | [Mission-3](Mission-3) |
| 4 | Gaming company: revenue, publisher and genre analysis, plus review and engagement analysis | SQL | [Mission-4](Mission-4) |
| 6 | Sales analysis: Power BI dashboard comparing a primary dataset with a secondary (Amazon) dataset | Power BI, DAX | [Mission-6](Mission-6) |

## Mission details

### Mission 1: Supermarket sales (Excel)
Answered ten business questions on supermarket transaction data, including:
- filtering transactions by branch and time
- standardising dates to `YYYY/MM/DD`
- adding derived columns (review length, null/blank flags)
- calculating revenue by product line
- working out total profit from per-category gross margins
- comparing member and normal customer purchasing patterns

Files: `Mission1 Question Sheet.xlsx`

### Mission 2: Airline social media engagement (Excel / Power Query)
Analysed airline social media post data:
- built a High/Low `Status` column in Power Query
- ranked top users by post count
- found peak posting day and hour
- identified duplicate post IDs
- produced a monthly line chart of highly-liked posts
- applied conditional formatting by content quality rating
- used VLOOKUP to build an Interaction Score
- categorised posts by time of day

Files: `M2 - Question Sheet.xlsx`

### Mission 3: Job listings (SQL)
Wrote SQL queries to explore and clean a job listings dataset:
- `SELECT` with filters on job title, experience level, employment type, location and company size
- average salary by job title
- `UPDATE` and `DELETE` statements to correct inconsistent records

Files: `M3 - Question Sheet.xlsx`

### Mission 4: Gaming revenue and reviews (SQL)
Analysed three related tables (game descriptions, revenue, reviews) to support development and publisher strategy.
- **Cleaning:** fixed inconsistent genre labels (`Actioned` to `Action`, `Strategies` to `Strategy`).
- **Revenue analysis:** total revenue per game, top 5 games, top 3 genres, best year, top publishers, and revenue by price band.
- **Review analysis:** review rate per game, share of English reviews, Helpful/Funny percentages, and games ranked within each genre by reviews and revenue (using `RANK()`).
- **Techniques:** `INNER JOIN`, `LEFT JOIN`, `CASE`, aggregation, window functions.

Files: `Mission 4 Report.docx`, `M4.pdf`, `SQL- Query1.sql`, `SQL Qurey.docx`

### Mission 6: Sales dashboard (Power BI)
Built a Power BI report on sales data, compared against a secondary Amazon sales dataset:
- sales by category, country and month
- DAX measures for total sales
- a comparison of the two datasets
- recommendations on high-sales periods, strong categories and markets, and underperforming months and locations

Files: `Mission_6_Report_300926.pdf`, `Mission_6_Report_300926.pptx`, `M6-G2.pbix`, `Power BI Mission6_290926.pbix`

## About
**Subhashree Chandrakasan**: Data Analyst | Power BI | DAX | Excel | Python | SQL
[LinkedIn](https://www.linkedin.com/in/subhashree-chandrakasan-54aa3912b)
