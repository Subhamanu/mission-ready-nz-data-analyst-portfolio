# Data Analyst Portfolio | Mission Ready NZ

**Turning raw data into clear business decisions.**
Hands-on analysis projects from the **Mission Ready NZ Data Analyst course**, taking real-world style datasets from messy spreadsheets to SQL queries, an interactive Power BI dashboard, and Python (pandas, visualisation and machine learning).

![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white)
![pandas](https://img.shields.io/badge/pandas-150458?logo=pandas&logoColor=white)
![Excel](https://img.shields.io/badge/Excel-217346?logo=microsoftexcel&logoColor=white)
![Power Query](https://img.shields.io/badge/Power%20Query-217346)
![SQL](https://img.shields.io/badge/SQL-MySQL-4479A1?logo=mysql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?logo=powerbi&logoColor=black)
![DAX](https://img.shields.io/badge/DAX-F2C811?logoColor=black)

## Featured projects

### Mission 4: What drives revenue in a gaming company? (SQL)
**The question:** A game developer and publisher wants to know where to focus future development, pricing and publisher strategy, using revenue, genre and review data.

**What I did:** Cleaned inconsistent genre labels, then joined three tables (game descriptions, revenue, reviews) to analyse revenue and customer engagement. Used `INNER JOIN`, `LEFT JOIN`, `CASE`, aggregation and `RANK()` window functions.

**Key findings**
- **One game dominates.** Counter-Strike earned about **407M**, nearly four times the next game, PUBG (about 106M), with Dota 2 third (about 91M).
- **Action is the strongest genre.** It earned about **1.26B**, versus 184M for Simulation and 73M for Role-Playing.
- **Valve leads publishers** with about **605M**, ahead of KRAFTON (106M) and Rockstar (57M).
- **Pricier doesn't mean more revenue.** The **$15-$24** price band earned the most (about 708M). The $35+ band earned about 407M.
- **2012 was the peak revenue year** in the dataset (about 428M).
- **Data quality flag:** some English-review and helpful-tag percentages came out above 100%. I flagged these for the dataset owner instead of reporting them as fact.

**Recommendation:** Study what makes the top games and the Action genre succeed, and price new releases in the $15-$24 range.

[Full report (PDF)](Mission-4/M4.pdf) · [Report (Word)](Mission-4/Mission%204%20Report.docx) · [SQL queries](Mission-4/SQL-%20Query1.sql)

---

### Mission 6: Sales performance dashboard (Power BI)
**The question:** Where, when and in which categories do sales perform best, and how do the findings compare between two datasets?

![Amazon Sales Dashboard built in Power BI](images/mission-6-dashboard.png)

**What I did:** Built an interactive Power BI dashboard on a secondary Amazon sales dataset, with sales by category, market, country, city and month, plus filters for ship mode and category. Wrote DAX measures (such as `Total Sales2 = SUM(Orders[Sales])`) and compared the results against the primary dataset.

**Key findings**
- Sales **fluctuate month to month** in both datasets, so peak periods can be planned for.
- Sales **vary by country and location**. The US and UK are the biggest spending countries.
- **Technology** is a strong category in the secondary data but does not appear in the primary data.

**Recommendation:** Plan stock and marketing around high-sales months, focus on top products and categories, and investigate the weak months and locations.

[Report (PDF)](Mission-6/Mission_6_Report_300926.pdf) · [Slides](Mission-6/Mission_6_Report_300926.pptx) · [Power BI file](Mission-6/Power%20BI%20Mission6_290926.pbix)

---

---

### Python: Predicting house prices with machine learning (team project)
**The question:** Which features drive house prices, and can a model predict them accurately?

**What I did:** In a team of three, we connected to Azure data, explored a housing dataset (square footage, bedrooms, bathrooms, floors, garage size, location score, distance to centre), and compared two models: Multiple Linear Regression and a Random Forest. Each of us owned part of the notebook, then we reviewed and combined it together.

**Key findings**
- Most houses sell between **$500K and $700K**, with fewer at either extreme.
- **Square footage has a positive relationship with price**, but it isn't the only driver. Some smaller houses still sell high.
- **Multiple Linear Regression slightly beat Random Forest**: RMSE of about **68,386** versus about **69,677** (Random Forest R² of about 0.63).
- Suggested next steps: feature selection, multicollinearity checks, handling outliers, and hyperparameter tuning for the Random Forest.

*(The notebook is a Microsoft Fabric export; the full page is not included here because it contains session data. Findings are taken from the notebook's written conclusions.)*

---

### Python: Sales data EDA (pandas, Matplotlib, Seaborn)
**The question:** What patterns and outliers are in an online retailer's sales data?

**What I did:** Loaded three Excel sheets (sales, invoices, products) into pandas, built a Sales column, merged the tables, and ran summary statistics. Used scatter plots, a histogram, a line chart and a correlation heatmap, plus group-by and pivot tables by country and product category.

**Key findings**
- The dataset has **83,277 sales rows**. Typical orders are small (median quantity 6, median sale about 12.50).
- **One extreme outlier** (a single order of 74,215 units worth about 77K) stretches the averages. I flagged it for investigation instead of treating it as normal.
- **Quantity and sales are almost perfectly correlated (0.98).**
- Sales fluctuate between 2016 and 2017.

[Notebook](Python/Mission-3/Mission-3-EDA-Sales-Dataset.ipynb)

---

## More projects

### Python fundamentals and pandas basics
- **Mission 1:** Core data structures (tuples, sets, dictionaries), conditionals and writing functions. [Notebook](Python/Mission-1/Mission-1-Data-Structures-and-Functions.ipynb)
- **Mission 2:** Pandas on an employee dataset: missing values, new and renamed columns, sorting, filtering and group-by aggregation. [Notebook](Python/Mission-2/Mission-2-Exploring-Data-with-Pandas.ipynb)


### Mission 1: Supermarket sales analysis (Excel)
**The question:** What do 1,000 supermarket transactions say about product performance, profit, and how members and normal customers buy?

**What I did:** Cleaned the data (dates standardised to `YYYY/MM/DD`, null and blank entries flagged, review-length column), then used pivot tables and formulas to answer ten business questions.

**Key findings**
- Total sales were about **323K**, with an estimated gross profit of about **57K** using the per-category margins.
- **Food and beverages** earned the most revenue (about **56.1K**), but the six product lines are close, from 49.2K (Health and beauty) to 56.1K.
- **Members** made 501 purchases and **normal customers** 499, so the split is almost even. Members spent slightly more in total (164.2K vs 158.7K) and per transaction (about 328 vs 318).
- **Buying patterns differ by product.** Members spent more on food, health, home and sports. Normal customers spent more on electronics and fashion.

**Recommendation:** Promote electronics and fashion to members, and food, health, home and sports to normal customers.

[Workbook with answers](Mission-1/Mission1%20Question%20Sheet.xlsx)

### Mission 2: Airline social media engagement (Excel and Power Query)
**The question:** When and how do customers engage with airlines on social media, and which posts matter most?

**What I did:** Worked with a dataset of about 27,000 posts and replies from four airlines. I built a High/Low influence status and a time-of-day `Post Urgency` column in Power Query. I also used pivot tables, `VLOOKUP`, `SUMIF`, `AVERAGEIF`, `COUNTIF` and `SUMPRODUCT` to calculate interaction and weighted scores, applied conditional formatting by content quality rating, and charted monthly trends.

**Key findings**
- **Airlines are the biggest posters.** The top seven posting accounts made **3,038** posts and replies between them, led by Qantas (1,088), Jetstar Australia (851) and Virgin Australia (743).
- **Monday is the busiest day** (4,838 posts, about 17.9%) and **Saturday the quietest** (about 9.3%).
- **The peak hour is Monday at 2am**, with 464 posts and replies.
- **Night-time posts** had the most "High" influence posts (8,492), ahead of morning (8,118).
- Found **23 duplicated post IDs** after stripping the airline prefix.
- Across rated posts, content rated "A" received **26,908 likes in total**, and rated "B" posts averaged **1.4 comments**.

[Workbook with answers](Mission-2/M2%20-%20Question%20Sheet.xlsx)

### Mission 3: Job listings explorer (SQL)
**The question:** What do salaries and roles look like across a data science job listings dataset, and how do you clean inconsistent records safely?

**What I did:** Wrote SQL against a jobs table covering job titles, categories, salaries, experience level, work setting and company size.
- `SELECT` queries with filters on title, experience level, employment type, location and company size.
- `GROUP BY` and `AVG` for average salary by job title.
- `UPDATE` and `DELETE` statements to correct employment types and remove low salaries, including the safe-update setting.

**Key findings**
- **Data Analysts average about 110K USD**, versus about **157K USD for Data Scientists** and about **185K USD for Machine Learning Engineers**.
- Senior leadership roles paid the most (Head of Data about 211K, Data Science Director about 201K).
- A check for missing or "Unknown" job titles returned **0 rows**, so no fix was needed.
- The salary cleanup removed **833 records** below 70,000.

[Workbook with queries and results](Mission-3/M3%20-%20Question%20Sheet.xlsx)

## Skills demonstrated
| Area | Skills |
|---|---|
| Data cleaning | Standardising formats, fixing inconsistent labels, handling nulls, spotting suspicious values |
| Analysis | Aggregation, joins, window functions, ranking, segmentation, trend analysis, correlation |
| Python | pandas, Matplotlib, Seaborn, regression modelling (scikit-learn), notebooks |
| Visualisation | Power BI dashboards, Excel charts, Matplotlib and Seaborn charts, conditional formatting |
| Communication | Findings, limitations and recommendations written for a business audience |

## About me
**Subhashree Chandrakasan**: Data Analyst | Power BI | DAX | Excel | Python | SQL
Based in New Zealand and open to data analyst opportunities.
[LinkedIn](https://www.linkedin.com/in/subhashree-chandrakasan-54aa3912b)
